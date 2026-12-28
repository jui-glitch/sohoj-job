let savedUserName = "";
let savedEducation = "";

function saveCV() {
  const name = document.getElementById('userName').value.trim();
  const edu = document.getElementById('education').value;
  const file = document.getElementById('cvPhoto').files[0];

  if (!name || !edu || !file) {
    alert("দয়া করে নাম, যোগ্যতা এবং সিভির ছবি দিন!");
    return;
  }

  savedUserName = name;
  savedEducation = edu;
  document.getElementById('statusMsg').innerText = "অভিনন্দন " + name + "! আপনার সিভি সফলভাবে জমা হয়েছে।";
}

function addJobPost() {
  const title = document.getElementById('jobTitle').value.trim();
  const edu = document.getElementById('jobEdu').value.trim();
  const salary = document.getElementById('jobSalary').value.trim();
  const email = document.getElementById('jobEmail').value.trim();

  if (!title || !edu || !salary || !email) {
    alert("দয়া করে পদের নাম, যোগ্যতা, বেতন এবং অফিসের ইমেইল দিন!");
    return;
  }

  const jobList = document.getElementById('jobList');
  const newJobDiv = document.createElement('div');
  newJobDiv.className = 'job-item';

  const h3 = document.createElement('h3');
  h3.innerText = title;

  const pEdu = document.createElement('p');
  pEdu.innerHTML = '<b>যোগ্যতা:</b> ';
  pEdu.append(edu);

  const pSalary = document.createElement('p');
  pSalary.innerHTML = '<b>বেতন:</b> ';
  pSalary.append(salary);

  const btn = document.createElement('button');
  btn.className = 'apply-btn';
  btn.innerText = 'ইমেইলে আবেদন করুন';
  btn.addEventListener('click', function () {
    applyJob(email, title);
  });

  newJobDiv.appendChild(h3);
  newJobDiv.appendChild(pEdu);
  newJobDiv.appendChild(pSalary);
  newJobDiv.appendChild(btn);

  jobList.prepend(newJobDiv);

  document.getElementById('jobTitle').value = "";
  document.getElementById('jobEdu').value = "";
  document.getElementById('jobSalary').value = "";
  document.getElementById('jobEmail').value = "";
  document.getElementById('postStatus').innerText = "নতুন চাকরির বিজ্ঞপ্তি যুক্ত হয়েছে!";
}

function applyJob(officeEmail, jobTitle) {
  if (!savedUserName) {
    alert("আবেদন করার আগে উপরে আপনার সিভি জমা দিন!");
    return;
  }

  const subject = encodeURIComponent(jobTitle + " পদের জন্য আবেদন");
  const body = encodeURIComponent(
    "স্যার/ম্যাডাম,\n\nআমি " + savedUserName + "। আমার শিক্ষাগত যোগ্যতা: " + savedEducation + "।\nআমি আপনার " + jobTitle + " পদে আবেদন করতে আগ্রহী। (আমার সিভির ছবি সংযুক্ত করে দিচ্ছি।)\n\nধন্যবাদ।"
  );

  window.location.href = `mailto:${officeEmail}?subject=${subject}&body=${body}`;
}
