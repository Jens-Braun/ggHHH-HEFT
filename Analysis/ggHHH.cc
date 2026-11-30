// -*- C++ -*-
#include "Rivet/Analysis.hh"
#include "Rivet/Math/MathConstants.hh"
#include "Rivet/Math/MathUtils.hh"
#include "Rivet/ParticleBase.hh"
#include "Rivet/Projections/IdentifiedFinalState.hh"
#include "Rivet/Tools/RivetYODA.hh"
#include <string>
#include <vector>

namespace Rivet {


  /// @brief Add a short analysis description here
  class MC_ggHHH : public Analysis {
  public:

    /// Constructor
    RIVET_DEFAULT_ANALYSIS_CTOR(MC_ggHHH);


    /// @name Analysis methods
    /// @{

    void init() {
      IdentifiedFinalState ifs(Cuts::abseta < 10.0);
      ifs.acceptId(25);
      declare(ifs, "IFS");

      book(h_HHH_mass, "HHH_mass", 250, 375, 2000.0);
      book(h_HHH_pT, "HHH_pT", 200, 0, 1000.0);

      vector<vector<int>> ids = {{0, 1}, {0, 2}, {1, 2}};
      for (int i = 0; i < 3; i++) {
          auto id = ids[i];
          string id_str = to_string(id[0]) + to_string(id[1]);
          h_HH_mass.push_back(Histo1DPtr());
          book(h_HH_mass[i], "HH_mass_" + id_str, 200, 250, 2000.0);
          h_HH_dR.push_back(Histo1DPtr());
          book(h_HH_dR[i], "HH_dR_" + id_str, 25, 0.5, 10.0);
          h_HH_dEta.push_back(Histo1DPtr());
          book(h_HH_dEta[i], "HH_dEta_" + id_str, 50, -5.0, 5.0);
          h_HH_dPhi.push_back(Histo1DPtr());
          book(h_HH_dPhi[i], "HH_dPhi_" + id_str, 64, 0.0, PI);
          h_HH_pT.push_back(Histo1DPtr());
          book(h_HH_pT[i], "HH_pT_" + id_str, 100, 0.0, 1000.0);
          h_H_pT.push_back(Histo1DPtr());
          book(h_H_pT[i], "H_pT_" + to_string(i + 1), 100, 0.0, 1000.0);
          h_H_eta.push_back(Histo1DPtr());
          book(h_H_eta[i], "H_eta_" + to_string(i + 1), 50, -5.0, 5.0);
          h_H_phi.push_back(Histo1DPtr());
          book(h_H_phi[i], "H_phi_" + to_string(i + 1), 25, 0.0, TWOPI);
      }
      h_H_pT.push_back(Histo1DPtr());
      book(h_H_pT[3], "H_pT", 100, 0.0, 1000.0);
      h_H_eta.push_back(Histo1DPtr());
      book(h_H_eta[3], "H_eta", 50, -5.0, 5.0);
      h_H_phi.push_back(Histo1DPtr());
      book(h_H_phi[3], "H_phi", 25, 0.0, TWOPI);
      book(h_HH_dPhi_fb, "HH_dPhi_fb", 30, -PI, PI);
    }


    /// Perform the per-event analysis
    void analyze(const Event& event) {
      const IdentifiedFinalState& ifs = apply<IdentifiedFinalState>(event, "IFS");
      Particles higgs = ifs.particlesByPt();
      if (higgs.size() != 3) vetoEvent;

      auto pHHH = higgs[0].momentum() + higgs[1].momentum() + higgs[2].momentum();
      h_HHH_mass->fill(pHHH.mass());
      h_HHH_pT->fill(pHHH.pT());

      vector<vector<int>> ids = {{0, 1}, {0, 2}, {1, 2}};
      for (int i = 0; i < 3; i++) {
          auto id = ids[i];
          auto p0 = higgs[id[0]].momentum();
          auto p1 = higgs[id[1]].momentum();
          auto p = p0 + p1;
          h_HH_mass[i]->fill(p.mass());
          h_HH_pT[i]->fill(p.pT());
          h_HH_dR[i]->fill(deltaR(p0, p1));
          h_HH_dEta[i]->fill(deltaEta(p0, p1));
          h_HH_dPhi[i]->fill(deltaPhi(p0, p1));

          auto pi = higgs[i].momentum();
          h_H_pT[i]->fill(pi.pT());
          h_H_eta[i]->fill(pi.eta());
          h_H_phi[i]->fill(pi.phi());
          h_H_pT[3]->fill(pi.pT());
          h_H_eta[3]->fill(pi.eta());
          h_H_phi[3]->fill(pi.phi());
      }

      auto h_fw = higgs[0];
      auto h_bw = higgs[0];
      if (higgs[1].rap() > h_fw.rap()) {
        h_fw = higgs[1];
      }
      if (higgs[2].rap() > h_fw.rap()) {
        h_fw = higgs[2];
      }
      if (higgs[1].rap() < h_bw.rap()) {
        h_bw = higgs[1];
      }
      if (higgs[2].rap() < h_bw.rap()) {
        h_bw = higgs[2];
      }
      h_HH_dPhi_fb->fill(mapAngleMPiToPi(h_fw.momentum().azimuthalAngle() - h_bw.momentum().azimuthalAngle()));
    }


    /// Normalise histograms etc., after the run
    void finalize() {
      scale(h_HHH_mass, crossSection()/femtobarn/sumOfWeights());
      scale(h_HHH_pT, crossSection()/femtobarn/sumOfWeights());
      scale(h_HH_dPhi_fb, crossSection()/femtobarn/sumOfWeights());
      for (int i = 0; i < 3; i++) {
          scale(h_HH_mass[i], crossSection()/femtobarn/sumOfWeights());
          scale(h_HH_dR[i], crossSection()/femtobarn/sumOfWeights());
          scale(h_HH_dEta[i], crossSection()/femtobarn/sumOfWeights());
          scale(h_HH_dPhi[i], crossSection()/femtobarn/sumOfWeights());
          scale(h_HH_pT[i], crossSection()/femtobarn/sumOfWeights());
      }
      for (int i = 0; i < 4; i++) {
          scale(h_H_eta[i], crossSection()/femtobarn/sumOfWeights());
          scale(h_H_phi[i], crossSection()/femtobarn/sumOfWeights());
          scale(h_H_pT[i], crossSection()/femtobarn/sumOfWeights());
      }
    }

    /// @}


    /// @name Histograms
    /// @{
    Histo1DPtr h_HHH_mass, h_HHH_pT;
    vector<Histo1DPtr> h_HH_mass, h_HH_dR, h_HH_dEta, h_HH_dPhi, h_HH_pT;
    vector<Histo1DPtr> h_H_eta, h_H_phi, h_H_pT;
    Histo1DPtr h_HH_dPhi_fb;
    /// @}

  public:
    string experiment()         const { return "MC"; }
    string year()               const { return "2026"; }
    string inspireId()          const { return ""; }
    string collider()           const { return "LHC"; }
    string summary()            const { return ""; }
    string description()        const { return ""; }
    string runInfo()            const { return ""; }
    string bibKey()             const { return ""; }
    string bibTeX()             const { return ""; }
    string status()             const { return "UNVALIDATED"; }
    vector<string> authors()    const { return vector<string>(); }
    vector<string> references() const { return vector<string>(); }
    vector<std::string> todos() const { return vector<string>(); }


  };


  RIVET_DECLARE_PLUGIN(MC_ggHHH);

}
