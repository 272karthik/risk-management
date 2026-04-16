module.exports = async function () {

  const { Risks } = this.entities;

  this.after('READ', Risks, (data) => {

    if (!Array.isArray(data)) {
      data = [data];
    }

    data.forEach(risk => {

      const impact = risk.impact || 0;

      if (impact >= 100000) {
        risk.criticality = 1; // High (Red)
      } else if (impact >= 50000) {
        risk.criticality = 2; // Medium (Yellow)
      } else {
        risk.criticality = 3; // Low (Green)
      }

    });

  });

};