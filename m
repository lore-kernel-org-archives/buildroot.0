Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BE5606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KFjBOL8i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hypfARnS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09230810CE;
	Thu, 24 Dec 2026 06:57:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Dfc9Ajst-wM; Thu, 24 Dec 2026 06:57:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3667680FF2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095428;
	b=Pb6rUKq6ZpDzv/9GU3FXAw9uUcgHs+qT+pzZh/4d2y2AHDTjjxgjjJbJ/xFnPLQGg4jj
	 ElfB/Y8I7l7JYd3gp3N+2SW5VdcuXtuYdW5s9dySll5fyPhAZ1r7XLL4s8SZ0jvEVOUUH
	 /FjYkEPehFRZHpukR8q1nQUJjdQE+DdrdZDcRjO2nDINmoR0xzeKuA2dWvN2gi8CVAXJg
	 CWI55dSCWG+Ic04Aq8Ntx3DsF6LXNYHMTZLhX6qD8ILPntDzbb1hfPpmMT7dUVzyE5RlO
	 H9tiUbVw5Lm7oo+GQCTpjX5Wd4YN//AGdtD+PCVMdt+rarR2aeUNw2rIEkwpn+9d/tQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qEm21G0yeDVcoO7ehpW0pqaCqYxlGDnDbAve4/Zb67I=;
	b=FrtAAvQeHeyb2GN4Hv89m8+J20oGJhS8VaCfpdw2lw0g2N7/b/vjnooiAFXiHktwye+G
	 UqcdplrOsqUhc3Qfhn+UQO51jVrvlK1JPXxg4s/kRb6eL+kOu0NnvXLmuiAzBhATyIqJa
	 k72J6zi4Uflt5/3VNfbVsycmKnWoKUlfvKaX2votT+L2mFikunA/uwmatqqOY2XUv7bBp
	 1Qcxyz1+6wz9k6zJl8IeBvy1XssJPfL5IZuM5aZrJ50hZojKkFFutfBJo+kuzHZi14RuB
	 2EmFcD27FjHsxx4OeALIx2ZQL0iqY0hT155yciDcl+tAz1F0NSsrNeyBPmqpMKQoDCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095428;
	bh=qEm21G0yeDVcoO7ehpW0pqaCqYxlGDnDbAve4/Zb67I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KFjBOL8it049tKQ8Sse/4PARtg89a+TJM2vbHncNfbM4CQfXTzgpu0QBLaLKfqFkC
	 y0JjPSahII9pkVO76UJtmmcTHXTXEd0d3mVy3VVCv9AZi/AH59fkSU1sTQWxOBibo7
	 19rDUcxcwMAVw3LqLNuvAfCjMq3823SqXdsZrxTPaCz6MFvnZrnEiuiEoGKjguwr1n
	 9eqHwvcQScLQENLui45fJ+96Vz9nR/VU2bFsv63iGa8tZk0No4KZYmt21NQYpEs4gX
	 0dIx9KkAFO/jFWm39G+vEAIW6UHuDSsWIELP7hQjGhuP31ibuELKTVNjYWk9mi2vVA
	 zysadPuAYN+8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3667680FF2;
	Thu, 24 Dec 2026 06:57:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DFF9E2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C78DB60BA6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7tU4T1eDAeUQ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E28AC60B8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hypfARnS
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E28AC60B8D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckvxINqkiOfWgckxx6LkW; Thu, 24 Dec 2026 07:56:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095415; bh=Y5rktmaeYgJy+t2LBwR0FDdPvFPF/skYamdgP4lr4lk=;
 h=From:To:Subject:Date:MIME-Version;
 b=hypfARnSOIbFhC15LVVOXn+eS6tJ3alfT9LdQ2ghcMwoISm3CFRoqMI3XEbXkgccR
 cwosUeyk4mx5dx5hUs0px8c/UHpgRa2QukhHMxg3uAdqgRwGy8p+67mgkQT5TtRT69
 sZ/N4T29jHzPvCN4cP9YNgWldyxRpoI1SaZx6EeSONDZuiZ1Vj65CBixDyEI+xrSq5
 fBg/JAIqq1dhbUrR8XRhFWq6cHZnp5HkYgEQZQd/3evUTgYQiqFHpiW+/OtnLbFr/H
 HMq0qeOtQovDxPVOKzoZamOumeOC+FbwtPcANoBdgcSa5Xadmq2RfpuzUXdKpoVxhC
 rUwA30Zddx0Rg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:56:49 +0100
Message-ID: <2466a7ae461c21c9f6e5d2d4a0bbdfffaeb6dde4.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfC+kQh8qR3Zi7okawhqXQ/snIUtlLFdoNtsDrCxXQYCnOY6Cuj7amvKIByCxeyoKN6Gt7MzEvzlin3DC3XyaNViWlFcYybHninPaoI0orD6fwc6K7c+o
 sl3aHvR4lW1T9rYPBBLL6p8CmtPi82S18qDvgV3KXrYbhdfdjS3wq2cJn7SbL2HoIMMLidlVlj9+cqKHMN+PSYj2l6kNITHhnUNaHy4ruTM8r9f8Bfcma4Z8
 4tn/IjRtSZQjMmw/qDzK3TqUfd4cG8PrsDsc054Bsm0=
Subject: [Buildroot] [PATCH 09/21] package/rockchip-mali: bump to version
 34f626298b and add GPU selection
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The package still uses a 2018 libmali revision and only provides the
Mali-G31 rxp0 library. The libmali repository provides libraries for
all the Mali GPUs found on Rockchip SoCs, so add a choice of GPU and,
for each GPU, of library version:
- Utgard Mali-400 r7p0 (arm only, r1p1 or r3p0 GPU) and Mali-450 r7p0
- Midgard Mali-T760 (arm only, r0p0 or r1p0 GPU) and Mali-T860, r18p0
  or r14p0
- Bifrost Mali-G31 rxp0, g2p0 or g24p0
- Bifrost Mali-G52 g24p0, g13p0 (aarch64 only), g2p0 or r25p0 (aarch64
  only)
- Valhall Mali-G310 g29p1
- Valhall Mali-G610 g24p0 or g6p0 (aarch64 only), with the matching CSF
  firmware
then an option to use the smaller library without OpenCL where there
is one, and for the G310 and G610 g24p0, which also provide a Vulkan
driver, an option to install its ICD manifest.

The window system of the library follows the ones that are enabled,
as it already did for Wayland: Wayland, X11 (Xorg), X11 + Wayland
where the library supports both, else GBM only, which all the
libraries support. Where there is one, an option selects the library
whose default EGL display is offscreen instead (with Wayland if it is
enabled), and the Mali-G52 g13p0 library only exists as an offscreen
one.

The latest revision dropped some of these libraries, among them the
Mali-G31 rxp0 one. So take them from the last revision that provides
them (968a490837), and keep rxp0 as the default Mali-G31 version.

Each library only works with the kernel driver that provides its
user/kernel interface, so select the matching one:
- Utgard (API version 900): mali-utgard-driver
- Midgard (kbase 10.x with the job layout of Rockchip):
  mali-midgard-driver
- Bifrost Mali-G31 rxp0 (kbase 10.x): mali-driver, as before
- other Bifrost (kbase 11.x, job manager): mali-bifrost-driver
- Valhall (kbase 1.x, CSF): mali-valhall-driver

mali-valhall-driver loads the CSF firmware under its own release name,
so also add a symlink with that name to the Mali-G610 firmware. This
firmware is from DDK g21p0-01eac0, and Rockchip says that it must be
used with the driver of the same DDK, so say it in the help text.

On arm, the Bifrost and Valhall libraries are built for ARMv8 in
AArch32 state and the Utgard and Midgard ones for ARMv7 with NEON, so
depend on that. The Utgard-400 r3p0 library is linked with libffi.so
and libcrypto.so, so it depends on them.

The libmali repository now contains about 2.8 GB of libraries, so only
download the selected library (and the licence and firmware files)
from raw.githubusercontent.com. As the files have the same name for
arm and aarch64, and in both revisions, use a version that includes
the architecture, to have a hash file per revision and architecture,
and download them to a directory per version.

The EGL, GLES and GBM headers now come from mesa3d-headers (with the
GLES3 ones for all but the OpenGL ES 2.0 only Utgard GPUs), and the
.pc files are generated with the GBM version provided by each library.
Also add the libEGL.so.1, libGLESv1_CM.so.1, libGLESv2.so.2 and
libgbm.so.1 symlinks used by programs that dlopen() them. All the
libraries already have the libmali.so.1 soname, so host-patchelf is
not needed anymore.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../rockchip-mali.hash                        |  33 ++
 .../rockchip-mali.hash                        |  42 ++
 .../rockchip-mali.hash                        |  25 ++
 .../rockchip-mali.hash                        |  24 ++
 package/rockchip-mali/Config.in               | 403 +++++++++++++++++-
 package/rockchip-mali/rockchip-mali.hash      |   2 -
 package/rockchip-mali/rockchip-mali.mk        | 256 ++++++++---
 package/rockchip-mali/rockchip-mali.pc.in     |  10 +
 8 files changed, 728 insertions(+), 67 deletions(-)
 create mode 100644 package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-aarch64/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-arm/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-aarch64/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-arm/rockchip-mali.hash
 delete mode 100644 package/rockchip-mali/rockchip-mali.hash
 create mode 100644 package/rockchip-mali/rockchip-mali.pc.in

diff --git a/package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-aarch64/rockchip-mali.hash b/package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-aarch64/rockchip-mali.hash
new file mode 100644
index 0000000000..0df789718b
--- /dev/null
+++ b/package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-aarch64/rockchip-mali.hash
@@ -0,0 +1,33 @@
+# Locally calculated
+sha256  a4633fee633288c94ebc2cbe35ba36d3daa56de3e9fb1a50ba2eb556103b3d2a  libmali-bifrost-g31-g24p0-gbm.so
+sha256  5a3c61a744fa5c74badf42643eab0eb8ed9ec6375a0839e7155af2b79352f462  libmali-bifrost-g31-g24p0-nocl-wayland-gbm.so
+sha256  3fd3067ce7fe82fdbe77d1c395eb20459d438f88f09d6e60f452792f4d7c6d23  libmali-bifrost-g31-g24p0-wayland-gbm.so
+sha256  5743d92fd29d64446229bc20c1383344a0ea4684a0e871af5b433571fd73e644  libmali-bifrost-g31-g24p0-x11-gbm.so
+sha256  123514cc2e91c52fdb3bf0ac544b0bd2ad2052d359e642ab2e88f5fda2415991  libmali-bifrost-g52-g13p0-dummy-gbm.so
+sha256  9c1ca606d3845bde3a28bcd201e9415cf00ab25baf696c6d11a0ba9b4037e1a0  libmali-bifrost-g52-g24p0-dummy-gbm.so
+sha256  829a3ae720701cb552292f2762670668f200ec6616015e0c0044528fb55a5ab5  libmali-bifrost-g52-g24p0-dummy-wayland-gbm.so
+sha256  bc6be2fd5d8b46bb9d4cb22118a3ff77af1ca46cee1ac12bc78e27f89ba3ea3d  libmali-bifrost-g52-g24p0-gbm.so
+sha256  96d029f9411ba102c9bdfb2e3191e9d7a1bc03525ba2a6dddc34288eb220514e  libmali-bifrost-g52-g24p0-nocl-dummy-gbm.so
+sha256  15f94e34138ab315daab8d90b2bd17b792dc32d0b2206c6cc2efc670eff5f93d  libmali-bifrost-g52-g24p0-wayland-gbm.so
+sha256  81fe8371f523cbf6d1789a36ed38d60c67cabd3f8713aac6043f021114e1f9a0  libmali-bifrost-g52-g24p0-x11-gbm.so
+sha256  c6ef2752efa47e3656b28be6a6602aa4b37410d20a730a9c39a06f32e740a056  libmali-bifrost-g52-g24p0-x11-wayland-gbm.so
+sha256  43baf33a98a9feabc12a8b9772169db4befc9d1e37715c82dc26b06eb3917c0f  libmali-midgard-t86x-r18p0-gbm.so
+sha256  0f6386bb8b240d46e74e9310e7ba39f57766c5d974288c7ec600c26c032da172  libmali-midgard-t86x-r18p0-wayland-gbm.so
+sha256  591c85b6f5112002b52b54c40ca7fcaa4c1ba613cd1691c28504db8fb7521466  libmali-midgard-t86x-r18p0-x11-gbm.so
+sha256  6737a74dcf6abaeb072383f89698f073cd1fd204eaf811cc438638c12288ea77  libmali-utgard-450-r7p0-gbm.so
+sha256  e2ae55e15c5daee68b6cf9bd18ed99ed4fd325c0b15da841edb4cf16853ef113  libmali-utgard-450-r7p0-wayland-gbm.so
+sha256  eaf448e3e46fc4ceffa0bed14fa4e27ce474227f22a5a3f97f5d08d77d527b67  libmali-utgard-450-r7p0-x11-gbm.so
+sha256  3efba2f2f156535f56241430af881288472693944f146296bcccb789cf29da71  libmali-valhall-g310-g29p1-dummy-gbm.so
+sha256  f06da500e72521ae475de6bbdf7ba22f3189ebdd4f468af615e8ee6a33bab6be  libmali-valhall-g310-g29p1-dummy-wayland-gbm.so
+sha256  afaf2b890e8884c449baa5371f2fd18230fd16fcc400347c3e1293290a3f6fa1  libmali-valhall-g310-g29p1-gbm.so
+sha256  c3724937ecace9c76f3d91dbe17b667054bea376eba2b219fb0d045d3d0e9ecc  libmali-valhall-g310-g29p1-wayland-gbm.so
+sha256  a9422367397ed7c4b145ea1c3446ea2d350e839c0983adede430d10a2e804866  libmali-valhall-g310-g29p1-x11-gbm.so
+sha256  bb4df8acf8e5156c4b3dae6139f6f98b1c604238cc1696944917e24bf76a403c  libmali-valhall-g310-g29p1-x11-wayland-gbm.so
+sha256  806cd024057dab6de376f475fcf45a28c31a87cc478e505fc1343ab62f1c1f4a  libmali-valhall-g610-g24p0-dummy-gbm.so
+sha256  ff17427b07819e4ef51e6c0f9dd2bb3e48224187dd5806dcc8bbd9ed321af0e0  libmali-valhall-g610-g24p0-dummy-wayland-gbm.so
+sha256  4d7cb76a1d073c39a4fee34692e0422b1421ff258045a6cef40e9f91492c89a6  libmali-valhall-g610-g24p0-gbm.so
+sha256  f84e9872f70ada59561d70e4fee7241fd46d5666aaf4aae3501a39bae51b4ca4  libmali-valhall-g610-g24p0-wayland-gbm.so
+sha256  ace6f6d834f2d38ebd349b70086fa040a22ea18665a27a3c00793103354d5993  libmali-valhall-g610-g24p0-x11-gbm.so
+sha256  41034c6e68bee3a8a1cd5ba8c7518cb7cf521d817e22137843692ed0c3080006  libmali-valhall-g610-g24p0-x11-wayland-gbm.so
+sha256  60ffa376edec8c402dc0ee9357c685d835ec2e0fb3d0778f303d08a9802d57f1  mali_csffw.bin
+sha256  a78acc73de9909efb879800d4daa4640c4aaa55cd751238a133954aba15e4285  END_USER_LICENCE_AGREEMENT.txt
diff --git a/package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-arm/rockchip-mali.hash b/package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-arm/rockchip-mali.hash
new file mode 100644
index 0000000000..5a52b26220
--- /dev/null
+++ b/package/rockchip-mali/34f626298b0e8f884545365b66bb47678266e8d7-arm/rockchip-mali.hash
@@ -0,0 +1,42 @@
+# Locally calculated
+sha256  b49886c16f0bf624f270e22e03031dc334878a2b902d1de6bbbb474701d35fe0  libmali-bifrost-g31-g24p0-gbm.so
+sha256  5029baaed95e9e91df327664dff780ed1cf2d52eeb6dd169ff5e7888918fca05  libmali-bifrost-g31-g24p0-nocl-wayland-gbm.so
+sha256  14f557d2b4fc003e301c6dc7e148b7e39f440b9ce660bdabcd69cb94a7299737  libmali-bifrost-g31-g24p0-wayland-gbm.so
+sha256  2a4b7c701902924b387cab0d4b4de5afd2035be7c3e7cb3fa2b8a994a2c78160  libmali-bifrost-g31-g24p0-x11-gbm.so
+sha256  2fb6737d40ac30dd916c1594b82309ac93befb0220b74dee8544f9ed01123219  libmali-bifrost-g52-g24p0-dummy-gbm.so
+sha256  95722b31695176943639b7290faf6ce070b33b01e19c7f0243574447577d7fcb  libmali-bifrost-g52-g24p0-dummy-wayland-gbm.so
+sha256  78d4500687c47e32e4a03e306eabaf2bc1d306ac2ab250a7ad3ea2502315fe6c  libmali-bifrost-g52-g24p0-gbm.so
+sha256  c9751330bb78766209844a22030cceb7feef98b6711d668934be2a17dfa992ec  libmali-bifrost-g52-g24p0-nocl-dummy-gbm.so
+sha256  67d7d1d275eb437b6d4470529230c8bc6289bdf0a288fdc3ab5ee2bd648a95f6  libmali-bifrost-g52-g24p0-wayland-gbm.so
+sha256  2c6a766bc8a515cbe20b1e386e7f692f8f8bb1f7ad92bae867b6c33186ffd3c7  libmali-bifrost-g52-g24p0-x11-gbm.so
+sha256  4b0cfea19e0d60f6337f840c782cae244c901c1cbd5db8e4fb471be70eca6784  libmali-bifrost-g52-g24p0-x11-wayland-gbm.so
+sha256  5c0041d11b7d7570a9ddb3f71d41f027b01fa80805d03c11028b4e2dd06396eb  libmali-midgard-t76x-r18p0-r0p0-gbm.so
+sha256  4ee8445d0bf06dfaf4592c81cd0839052232e3ec6bcb4bd7b7f040b86e070f2c  libmali-midgard-t76x-r18p0-r0p0-wayland-gbm.so
+sha256  85c5d59b070bd1aea756a0ca60149aac958641384236d0973ebc4ecc832d3d67  libmali-midgard-t76x-r18p0-r0p0-x11-gbm.so
+sha256  e91bac29efc385318c1439f089af781a476b5d2973d8b2fe8cf5d670be5762ca  libmali-midgard-t76x-r18p0-r1p0-gbm.so
+sha256  1f128ef7f193a3a80e799ea4a0bd51a88ffcbc64620daf25f47419eca7433b42  libmali-midgard-t76x-r18p0-r1p0-wayland-gbm.so
+sha256  fdd57125324f5d3e85479ca765c4513df36bd28b206959e33b3d9b6bd7369bcc  libmali-midgard-t76x-r18p0-r1p0-x11-gbm.so
+sha256  10e2a1c1d2c8c5d7461a48f7f0e1f786959dd7a71e7cf9adb14fb1bdba768386  libmali-midgard-t86x-r18p0-gbm.so
+sha256  71d20a0ece94ecff8cbc9600118c298002bcb328b7981372f25061019d98daff  libmali-midgard-t86x-r18p0-wayland-gbm.so
+sha256  7532a6770295741ce0f0155e3d90cefa93836136a7eaad5814b0297770dd1be9  libmali-midgard-t86x-r18p0-x11-gbm.so
+sha256  a4080756b7e0ab157aaf2a5281287ea56038c14b45aac6a7308ccd1aa9d332fa  libmali-utgard-400-r7p0-r1p1-gbm.so
+sha256  470e8d2ee32e3b5409af4880dc4cc106ab65babf7fe913f2a29e6e95408d3a1f  libmali-utgard-400-r7p0-r1p1-wayland-gbm.so
+sha256  c8f3c0c3208113df472986b021101e90bf2c4d9cf11a93b0fe5ce7cd628d34a7  libmali-utgard-400-r7p0-r1p1-x11-gbm.so
+sha256  2cf4eb5a383a87a4bfd6e3446df14f240007e211419b61c9d825b7747fe4a7e2  libmali-utgard-400-r7p0-r3p0-wayland-gbm.so
+sha256  19b209307d9341c8d71a0b526624bd1d0363ae365870825eca940594ec0a9d6e  libmali-utgard-450-r7p0-gbm.so
+sha256  06bd1e512ddec5e9ac01f719ccc41018df079da4023ccf82914ba25252c41a7c  libmali-utgard-450-r7p0-wayland-gbm.so
+sha256  dfe6cf15c4675b51c7c43507bc843e328ea84f0d95902fb26298e706fd59c548  libmali-utgard-450-r7p0-x11-gbm.so
+sha256  9115ed366120445d31837234d621b0e12aad21e1b4063cc75b3223edc35959c1  libmali-valhall-g310-g29p1-dummy-gbm.so
+sha256  33cecd7f0f9aa80483b10788b9163c8fecaafe49c1a6fa5783096c11a2bb0780  libmali-valhall-g310-g29p1-dummy-wayland-gbm.so
+sha256  81aacb732a654f006626130e844ab34cb9f183a3eb7743785b654dd40b0c9986  libmali-valhall-g310-g29p1-gbm.so
+sha256  72ffde967ea340210815b5525f0125ca21294572c584c6d93665bfb5337099e9  libmali-valhall-g310-g29p1-wayland-gbm.so
+sha256  9c984b98db2dd0ec4619067b4bbf8380bb7fea06f810134c50c08f3bc23ab878  libmali-valhall-g310-g29p1-x11-gbm.so
+sha256  f2184aeb64db3d503d9a5589383a87a9d1b67067161ed6512c91ab1ad02a592b  libmali-valhall-g310-g29p1-x11-wayland-gbm.so
+sha256  993a4e0959ab8041b40ecddf915f2f642d1d7a61d5e17af2f783fa9e1d557755  libmali-valhall-g610-g24p0-dummy-gbm.so
+sha256  4eb5d87853d16b26e4febc4b75b4227e1c0412e83d321ac86a51d74bf2bba78f  libmali-valhall-g610-g24p0-dummy-wayland-gbm.so
+sha256  6cb1769fde88329a670c152574e05d2e026305c9bfe43a081f3c44f8411eb15a  libmali-valhall-g610-g24p0-gbm.so
+sha256  fb0b088b46a5fa1492fb1acf93170730e50aa2a8091614886fa087c7eb938d85  libmali-valhall-g610-g24p0-wayland-gbm.so
+sha256  d0fb49380c41130f7eb629759b736b66d846c480f65df6e262933b5cd1d798ed  libmali-valhall-g610-g24p0-x11-gbm.so
+sha256  332ef50d3f814d22a6700a0b949b8a3d23ccefde76e8308c8ea3c8cdad4f8a5b  libmali-valhall-g610-g24p0-x11-wayland-gbm.so
+sha256  60ffa376edec8c402dc0ee9357c685d835ec2e0fb3d0778f303d08a9802d57f1  mali_csffw.bin
+sha256  a78acc73de9909efb879800d4daa4640c4aaa55cd751238a133954aba15e4285  END_USER_LICENCE_AGREEMENT.txt
diff --git a/package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-aarch64/rockchip-mali.hash b/package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-aarch64/rockchip-mali.hash
new file mode 100644
index 0000000000..df956373f6
--- /dev/null
+++ b/package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-aarch64/rockchip-mali.hash
@@ -0,0 +1,25 @@
+# Locally calculated
+sha256  0ad3f3615b61bbe6f4b250c8d327c15240034ff18fc1b90b088b530790f452e7  libmali-bifrost-g31-g2p0-gbm.so
+sha256  19b65bafd3a170dbe165fd847bb53f61ddeaae7831b7ab08c4d5192759adce3e  libmali-bifrost-g31-g2p0-wayland.so
+sha256  d639cdce42f4923b28c67641758169d91e68441a910e5b4a80b938ba1a7ed1ef  libmali-bifrost-g31-g2p0-without-cl-wayland.so
+sha256  9b791d83132c314d19a175a8ccae452d0b7bda895c8d9767b8dfe2a3cb9ea6f7  libmali-bifrost-g31-g2p0-x11.so
+sha256  b63cd6039affb8a14e428fa581999307745a548a8589cbf453f983da4235ed78  libmali-bifrost-g31-rxp0-gbm.so
+sha256  434173091418a81470469a8adf8dd577516888928b85e0798995df656acdb867  libmali-bifrost-g31-rxp0-wayland.so
+sha256  dd0dafb566d666c7e021da2b76d473124d0df5b3fa81d68b4ba30fdec61e57a6  libmali-bifrost-g31-rxp0-without-cl-wayland.so
+sha256  8fa53dd024041c5cba3237c7742ffa44c22478b12c43e09220db8c0c70b4da49  libmali-bifrost-g31-rxp0-x11.so
+sha256  ea0d1d821341eaaeada06eabc353cc501aabcabc178168a5d21fdb4e6ee446f3  libmali-bifrost-g52-g2p0-dummy-gbm.so
+sha256  bf45350cd8646357d63538522780a0b651648061865aea517f20cac76c0450ad  libmali-bifrost-g52-g2p0-gbm.so
+sha256  e2a0938af4f1326ec5e2f96fa4f089f5f2e6be3c13e8aeae8c10d94587d93c96  libmali-bifrost-g52-g2p0-wayland.so
+sha256  b22bd9a76a0545da5f9b87a20e5e2c58d2448014072a8626c3b7deb3cc00b84d  libmali-bifrost-g52-g2p0-without-cl-dummy-gbm.so
+sha256  dbd47c35f02bee5e7a4564e42b24193b485df27ba8190074a9453af84f5574d0  libmali-bifrost-g52-g2p0-x11.so
+sha256  1685303721dc2c2e760e0edda7413b98621a39a3290e6a245d13088fa88eeccb  libmali-bifrost-g52-r25p0-wayland.so
+sha256  e81aac51fc5b24a0219289515cdfbe4aa849869ae2a123e94ef43040e8f51e7f  libmali-bifrost-g52-r25p0-x11.so
+sha256  80046f9fcfa63edeb6e64f19d5f91884f444cb4e9cf6f6300d951e8e5584da35  libmali-midgard-t86x-r14p0-gbm.so
+sha256  7ae9274656744e6c3a5a76307e07dfbf751d668967f7e76910c5822d5a9a7d9b  libmali-midgard-t86x-r14p0-wayland.so
+sha256  8545eb74e8714c13533e2ce78a94c1c173c21592135887fc2c5fceec73271e54  libmali-midgard-t86x-r14p0-x11.so
+sha256  f01cceb3f58c6b2625f9e820580baa5787d1973646fd55d6bd90a34e99e73b60  libmali-valhall-g610-g6p0-dummy-gbm.so
+sha256  482300464b04d30175b24857e88b2fc36dc10eb7d28529e8b8d0066b5dd55dd7  libmali-valhall-g610-g6p0-gbm.so
+sha256  3c4c5a71e3e32768242463f2f08b98f77175fb2ee03e98b7f9e74aa2fd9b3b39  libmali-valhall-g610-g6p0-wayland.so
+sha256  958d0da0403d8443729cce5cc6b7277883d9b00740100e6666d602896ef2cdad  libmali-valhall-g610-g6p0-x11.so
+sha256  e7a0b46fd677c32e08c0b8817fd1c563c3aca013dac74e17691f373b970dbbab  mali_csffw.bin
+sha256  a78acc73de9909efb879800d4daa4640c4aaa55cd751238a133954aba15e4285  END_USER_LICENCE_AGREEMENT.txt
diff --git a/package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-arm/rockchip-mali.hash b/package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-arm/rockchip-mali.hash
new file mode 100644
index 0000000000..143c971df5
--- /dev/null
+++ b/package/rockchip-mali/968a49083754f4c63ae02c4c54f866cb8c83d661-arm/rockchip-mali.hash
@@ -0,0 +1,24 @@
+# Locally calculated
+sha256  d0445691501e132ba6478fcd44acde58ecc77ac2fb50d5a37cd1bbcfdf6f304d  libmali-bifrost-g31-g2p0-gbm.so
+sha256  bce310f6d83dbaa09ac990bb000fc25ede0a8e9dd6d028fa51e04e2e6d11745e  libmali-bifrost-g31-g2p0-wayland.so
+sha256  2f1c50dc105ea8f3244cd6e8eaf2de72ea6e5200787d07cd8cf33fe4c9e4aa1e  libmali-bifrost-g31-g2p0-without-cl-wayland.so
+sha256  98b72e30beb2a6b7892e91b60826f4624072577e6dabbe28216b7090315decf3  libmali-bifrost-g31-g2p0-x11.so
+sha256  873cf904573b68f380d53d512d10fa2df9d8febe414f393dcd26e5eed07530bf  libmali-bifrost-g31-rxp0-gbm.so
+sha256  70a0d8762105baf5ab4d848a4a5386bd527119e7c279bded666613168506c707  libmali-bifrost-g31-rxp0-wayland.so
+sha256  bd51bd4977366438a80c162a30146c5d2d79da47a960536e50c88446234d75d1  libmali-bifrost-g31-rxp0-without-cl-wayland.so
+sha256  39ec48cf83eaf15dcc3de6e679d30704c92e2331d41798b70c1635f00448ba44  libmali-bifrost-g31-rxp0-x11.so
+sha256  4258507f14c68421b279a9a5acd8edb09407cb1ef61b1cc2d1168bd701525120  libmali-bifrost-g52-g2p0-dummy-gbm.so
+sha256  45a71230d0f79a48a3e275d8b9255935b96d09f72d24c08b69b4025fc8e665d7  libmali-bifrost-g52-g2p0-gbm.so
+sha256  f21356e19e54c47ffdda4f1ac49be39e21140cc7cd9cecc8cde33e99f8b765c2  libmali-bifrost-g52-g2p0-wayland.so
+sha256  49f5b4a25086b5b9aee2004e57497117120c823dbe67019704de8897a4455d8a  libmali-bifrost-g52-g2p0-without-cl-dummy-gbm.so
+sha256  6b1fe47ef81edd92ed12bda9aa31641e13076aec3aa0e72f2737a2b4a6d7418c  libmali-bifrost-g52-g2p0-x11.so
+sha256  785f576a0dfab5f1ad193145b2e9357190c1acfa66b6e64cc6354038bd76bb79  libmali-midgard-t76x-r14p0-r0p0-gbm.so
+sha256  677c4029456166020f1fb679a3429f441d5bc80a0fe17f2630b001a9d5b14eb3  libmali-midgard-t76x-r14p0-r0p0-wayland.so
+sha256  e8310bc5a346e44a69d5ff9dbc68f1afac804acfa97f13295ab6f2a1da19bd6e  libmali-midgard-t76x-r14p0-r0p0-x11.so
+sha256  f79aeed63d58c6df420a7970d8c91fd40af0cb171cf999e432928749949ae813  libmali-midgard-t76x-r14p0-r1p0-gbm.so
+sha256  3e20a611049c428b87e691303c90a81de5ff9e2a5f01474284a545b6e0d1cdbf  libmali-midgard-t76x-r14p0-r1p0-wayland.so
+sha256  5678baf42951661dec7d6fdd6161c913a1aab6733329347038a08669c92c688e  libmali-midgard-t76x-r14p0-r1p0-x11.so
+sha256  9572c97c7a6cfec6234def1d9801d418a007bb31a13fffbefa9c9145e941925c  libmali-midgard-t86x-r14p0-gbm.so
+sha256  d810330c03ef50cece928d2ec3bd9362172ef6b5be707c4ead0207e07ef86651  libmali-midgard-t86x-r14p0-wayland.so
+sha256  aca5bf7c0e7887b5e0126dcc087c449f736d2ca670013a2497635cf1ad7e100c  libmali-midgard-t86x-r14p0-x11.so
+sha256  a78acc73de9909efb879800d4daa4640c4aaa55cd751238a133954aba15e4285  END_USER_LICENCE_AGREEMENT.txt
diff --git a/package/rockchip-mali/Config.in b/package/rockchip-mali/Config.in
index 5a23954af3..39de5bc0c5 100644
--- a/package/rockchip-mali/Config.in
+++ b/package/rockchip-mali/Config.in
@@ -2,7 +2,8 @@ config BR2_PACKAGE_ROCKCHIP_MALI
 	bool "rockchip-mali"
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on BR2_TOOLCHAIN_USES_GLIBC
-	depends on BR2_ARM_EABIHF || BR2_aarch64
+	# The arm libraries need NEON, and some of them ARMv8
+	depends on (BR2_ARM_EABIHF && BR2_ARM_CPU_HAS_NEON) || BR2_aarch64
 	# lidbrm. This would normally need a Config.in comment, but
 	# these blobs are linked against glibc, so we are sure to have
 	# thread support, so don't bother.
@@ -12,12 +13,17 @@ config BR2_PACKAGE_ROCKCHIP_MALI
 	select BR2_PACKAGE_HAS_LIBGBM
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
 	select BR2_PACKAGE_LIBDRM
-	select BR2_PACKAGE_MALI_DRIVER if BR2_LINUX_KERNEL
+	select BR2_PACKAGE_MESA3D_HEADERS
+	select BR2_PACKAGE_MESA3D_HEADERS_GLES3 if !BR2_PACKAGE_ROCKCHIP_MALI_UTGARD
 	help
 	  Install the binary user-space libraries for the ARM Mali GPU
-	  suitable for Rockchip platforms. This package requires a
-	  kernel with the ARM Mali GPU kernel driver enabled, as found
-	  in the 'mali-driver' package.
+	  suitable for Rockchip platforms.
+
+	  Each library needs a Mali kernel driver that provides the
+	  same user/kernel interface: see the help of each library
+	  version.
+
+	  https://github.com/JeffyCN/mirrors/tree/libmali
 
 if BR2_PACKAGE_ROCKCHIP_MALI
 
@@ -30,9 +36,394 @@ config BR2_PACKAGE_PROVIDES_LIBGLES
 config BR2_PACKAGE_PROVIDES_LIBGBM
 	default "rockchip-mali"
 
+choice
+	prompt "GPU"
+	default BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31
+	help
+	  Select the Mali GPU of the Rockchip SoC.
+
+	  On arm, the Bifrost and Valhall libraries are built for an
+	  ARMv8 CPU running in AArch32 state.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400
+	bool "Mali-400 (RK3036, RK312x, PX3SE)"
+	depends on BR2_arm
+
+config BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_450
+	bool "Mali-450 (RK3328, RK3528)"
+	help
+	  Utgard r7p0 library.
+
+	  It needs a Utgard kernel driver with API version 900, such
+	  as the one of the mali-utgard-driver package.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X
+	bool "Mali-T760 (RK3288)"
+	depends on BR2_arm
+
+config BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X
+	bool "Mali-T860 (RK3399)"
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31
+	bool "Mali-G31 (PX30, RK3326)"
+	depends on BR2_aarch64 || BR2_ARM_CPU_ARMV8A # ARMv8 code
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52
+	bool "Mali-G52 (RK3562, RK356x, RK3576)"
+	depends on BR2_aarch64 || BR2_ARM_CPU_ARMV8A # ARMv8 code
+
+config BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310
+	bool "Mali-G310 (RK3572)"
+	depends on BR2_aarch64 || BR2_ARM_CPU_ARMV8A # ARMv8 code
+	help
+	  Valhall g29p1 library, with Vulkan support.
+
+	  It needs a kbase kernel driver with the 1.x (CSF) user/kernel
+	  interface, such as the one of the mali-valhall-driver
+	  package, and its CSF firmware, which is not provided.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610
+	bool "Mali-G610 (RK3588)"
+	depends on BR2_aarch64 || BR2_ARM_CPU_ARMV8A # ARMv8 code
+	help
+	  The CSF firmware of the libmali repository, from DDK
+	  g21p0-01eac0, is installed as /lib/firmware/mali_csffw.bin
+	  and, with mali-valhall-driver, under the name that driver
+	  loads. Rockchip requires a kbase driver of the same DDK
+	  release as the firmware.
+
+endchoice
+
+if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400
+
+choice
+	prompt "Mali-400 revision"
+	default BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R1P1
+	help
+	  Select the revision of the Mali-400 GPU.
+
+	  The libraries need a Utgard kernel driver with API version
+	  900, such as the one of the mali-utgard-driver package.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R1P1
+	bool "r1p1 (RK3036, RK312x)"
+	help
+	  Utgard r7p0 library for the r1p1 GPU.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R3P0
+	bool "r3p0 (PX3SE)"
+	depends on BR2_PACKAGE_WAYLAND
+	select BR2_PACKAGE_OPENSSL
+	help
+	  Utgard r7p0 library for the r3p0 GPU, only available for
+	  Wayland.
+
+endchoice
+
+comment "Mali-400 r3p0 needs Wayland"
+	depends on !BR2_PACKAGE_WAYLAND
+
+endif
+
+if BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X || \
+	BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X
+
+choice
+	prompt "Midgard library version"
+	default BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R18P0
+	help
+	  Both versions of the Midgard libraries need the
+	  mali-midgard-driver kernel driver: their 10.x user/kernel
+	  interface has a different job layout from the one of the
+	  mali-driver package.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R18P0
+	bool "r18p0"
+
+config BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R14P0
+	bool "r14p0"
+	help
+	  From the last libmali revision that provides it.
+
+endchoice
+
+endif
+
+if BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X
+
+choice
+	prompt "Mali-T760 revision"
+	default BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X_R0P0
+	help
+	  Select the revision of the Mali-T760 GPU, as reported by
+	  the kernel driver.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X_R0P0
+	bool "r0p0"
+
+config BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X_R1P0
+	bool "r1p0 (RK3288W)"
+
+endchoice
+
+endif
+
+if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31
+
+choice
+	prompt "Mali-G31 library version"
+	default BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_RXP0
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_RXP0
+	bool "rxp0 (r6p0)"
+	help
+	  Bifrost r6p0 library, from the last libmali revision that
+	  provides it.
+
+	  It needs a kbase kernel driver with the 10.x user/kernel
+	  interface, such as the one of the mali-driver package.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G2P0
+	bool "g2p0"
+	help
+	  Bifrost g2p0 library, from the last libmali revision that
+	  provides it.
+
+	  It needs a kbase kernel driver with the 11.x (job manager)
+	  user/kernel interface, such as the one of the
+	  mali-bifrost-driver package.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G24P0
+	bool "g24p0"
+	help
+	  Bifrost g24p0 library.
+
+	  It needs a kbase kernel driver with the 11.x (job manager)
+	  user/kernel interface, such as the one of the
+	  mali-bifrost-driver package.
+
+endchoice
+
+endif
+
+if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52
+
+choice
+	prompt "Mali-G52 library version"
+	default BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0
+	help
+	  The Mali-G52 libraries need a kbase kernel driver with the
+	  11.x (job manager) user/kernel interface, such as the one of
+	  the mali-bifrost-driver package.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0
+	bool "g24p0"
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G13P0
+	bool "g13p0"
+	depends on BR2_aarch64
+	help
+	  Only available as an offscreen library, without X11 or
+	  Wayland.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G2P0
+	bool "g2p0"
+	help
+	  From the last libmali revision that provides it.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_R25P0
+	bool "r25p0"
+	depends on BR2_aarch64
+	depends on BR2_PACKAGE_WAYLAND || BR2_PACKAGE_XORG7
+	help
+	  From the last libmali revision that provides it. Only
+	  available for Wayland or X11.
+
+endchoice
+
+comment "Mali-G52 r25p0 needs Wayland or X11"
+	depends on BR2_aarch64
+	depends on !BR2_PACKAGE_WAYLAND && !BR2_PACKAGE_XORG7
+
+endif
+
+if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610
+
+choice
+	prompt "Mali-G610 library version"
+	default BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0
+	help
+	  The Mali-G610 libraries need a kbase kernel driver with the
+	  1.x (CSF) user/kernel interface, such as the one of the
+	  mali-valhall-driver package.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0
+	bool "g24p0"
+	help
+	  With Vulkan support.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G6P0
+	bool "g6p0"
+	depends on BR2_aarch64
+	help
+	  From the last libmali revision that provides it.
+
+endchoice
+
+endif
+
+config BR2_PACKAGE_ROCKCHIP_MALI_UTGARD
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_450
+	select BR2_PACKAGE_MALI_UTGARD_DRIVER if BR2_LINUX_KERNEL
+
+# Libraries for the kbase 10.x user/kernel interface of mali-driver
+config BR2_PACKAGE_ROCKCHIP_MALI_KBASE_10
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_RXP0
+	select BR2_PACKAGE_MALI_DRIVER if BR2_LINUX_KERNEL
+
+# The Midgard libraries need the Rockchip variant of the kbase 10.6
+# interface (its job layout), which mali-driver does not provide
+config BR2_PACKAGE_ROCKCHIP_MALI_KBASE_MIDGARD_RK
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X
+	select BR2_PACKAGE_MALI_MIDGARD_DRIVER if BR2_LINUX_KERNEL
+
+# Libraries for the kbase 11.x (job manager) user/kernel interface
+config BR2_PACKAGE_ROCKCHIP_MALI_KBASE_11
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G2P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G24P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52
+	select BR2_PACKAGE_MALI_BIFROST_DRIVER if BR2_LINUX_KERNEL
+
+# Libraries for the kbase 1.x (CSF) user/kernel interface
+config BR2_PACKAGE_ROCKCHIP_MALI_KBASE_CSF
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610
+	select BR2_PACKAGE_MALI_VALHALL_DRIVER if BR2_LINUX_KERNEL
+
+# Libraries that provide gbm_device_get_format_modifier_plane_count()
+config BR2_PACKAGE_ROCKCHIP_MALI_GBM_PLANE_COUNT
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R1P1
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_450
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G2P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G24P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT
+
+# Libraries that provide the GBM 21.3 API
+config BR2_PACKAGE_ROCKCHIP_MALI_GBM_21
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G24P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE
+
+# Window systems provided by the selected library
+config BR2_PACKAGE_ROCKCHIP_MALI_HAS_X11
+	bool
+	default y if !BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R3P0 && \
+		!BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G13P0
+
+config BR2_PACKAGE_ROCKCHIP_MALI_HAS_DUMMY
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52 && \
+		!BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_R25P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610
+
+# The X11 + Wayland and offscreen + Wayland libraries
+config BR2_PACKAGE_ROCKCHIP_MALI_HAS_MORE_PLATFORMS
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0
+
+config BR2_PACKAGE_ROCKCHIP_MALI_OFFSCREEN
+	bool "offscreen library"
+	depends on BR2_PACKAGE_ROCKCHIP_MALI_HAS_DUMMY
+	depends on !BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G13P0
+	depends on !BR2_PACKAGE_WAYLAND || \
+		BR2_PACKAGE_ROCKCHIP_MALI_HAS_MORE_PLATFORMS
+	help
+	  Use the library whose default EGL display is offscreen
+	  instead of X11, for offscreen rendering. It also supports
+	  GBM, and Wayland if enabled.
+
+# The window system of the library follows the ones that are enabled:
+# Wayland, X11 (Xorg), or both if the library supports them together,
+# else GBM only, which all the libraries support.
+config BR2_PACKAGE_ROCKCHIP_MALI_DUMMY_WAYLAND
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_HAS_MORE_PLATFORMS && \
+		BR2_PACKAGE_WAYLAND && BR2_PACKAGE_ROCKCHIP_MALI_OFFSCREEN
+
+config BR2_PACKAGE_ROCKCHIP_MALI_X11_WAYLAND
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_HAS_MORE_PLATFORMS && \
+		BR2_PACKAGE_WAYLAND && BR2_PACKAGE_XORG7 && \
+		!BR2_PACKAGE_ROCKCHIP_MALI_OFFSCREEN
+	select BR2_PACKAGE_LIBXCB
+	select BR2_PACKAGE_XLIB_LIBX11
+
+config BR2_PACKAGE_ROCKCHIP_MALI_WAYLAND
+	bool
+	default y if BR2_PACKAGE_WAYLAND && \
+		!BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G13P0 && \
+		!BR2_PACKAGE_ROCKCHIP_MALI_DUMMY_WAYLAND && \
+		!BR2_PACKAGE_ROCKCHIP_MALI_X11_WAYLAND
+
+# The library of the Mali-G52 g13p0 is only offscreen
+config BR2_PACKAGE_ROCKCHIP_MALI_DUMMY
+	bool
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_OFFSCREEN && \
+		!BR2_PACKAGE_WAYLAND
+	default y if BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G13P0
+
+config BR2_PACKAGE_ROCKCHIP_MALI_X11
+	bool
+	default y if BR2_PACKAGE_XORG7 && !BR2_PACKAGE_WAYLAND && \
+		BR2_PACKAGE_ROCKCHIP_MALI_HAS_X11 && \
+		!BR2_PACKAGE_ROCKCHIP_MALI_OFFSCREEN
+	select BR2_PACKAGE_LIBXCB
+	select BR2_PACKAGE_XLIB_LIBX11
+	select BR2_PACKAGE_XLIB_LIBXAU if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD
+	select BR2_PACKAGE_XLIB_LIBXDAMAGE if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD
+	select BR2_PACKAGE_XLIB_LIBXDMCP if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD
+	select BR2_PACKAGE_XLIB_LIBXEXT if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD
+	select BR2_PACKAGE_XLIB_LIBXFIXES if BR2_PACKAGE_ROCKCHIP_MALI_UTGARD
+
+config BR2_PACKAGE_ROCKCHIP_MALI_NO_OPENCL
+	bool "library without OpenCL"
+	depends on (BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31 && \
+		BR2_PACKAGE_ROCKCHIP_MALI_WAYLAND) || \
+		((BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0 || \
+		  BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G2P0) && \
+		 BR2_PACKAGE_ROCKCHIP_MALI_DUMMY)
+	help
+	  Use the variant of the library that does not include the
+	  OpenCL driver, which is about half the size.
+
+config BR2_PACKAGE_ROCKCHIP_MALI_VULKAN
+	bool "Vulkan ICD"
+	depends on BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310 || \
+		BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0
+	help
+	  Install the Vulkan ICD manifest, so that the Vulkan loader
+	  (vulkan-loader package) can use the Mali Vulkan driver.
+
 endif
 
 comment "rockchip-mali needs a glibc toolchain w/ C++, threads"
-	depends on BR2_ARM_EABIHF || BR2_aarch64
+	depends on (BR2_ARM_EABIHF && BR2_ARM_CPU_HAS_NEON) || BR2_aarch64
 	depends on !BR2_INSTALL_LIBSTDCPP || \
 		!BR2_TOOLCHAIN_USES_GLIBC || !BR2_TOOLCHAIN_HAS_THREADS
diff --git a/package/rockchip-mali/rockchip-mali.hash b/package/rockchip-mali/rockchip-mali.hash
deleted file mode 100644
index b19937fa07..0000000000
--- a/package/rockchip-mali/rockchip-mali.hash
+++ /dev/null
@@ -1,2 +0,0 @@
-sha256  1a291bbd75f317ee9205eb356aed617ac269db166ad6528a1734361cc08f8f7c  rockchip-mali-721653b5b3b525a4f80d15aa7e2f9df7b7e6042.tar.gz
-sha256  a78acc73de9909efb879800d4daa4640c4aaa55cd751238a133954aba15e4285  END_USER_LICENCE_AGREEMENT.txt
diff --git a/package/rockchip-mali/rockchip-mali.mk b/package/rockchip-mali/rockchip-mali.mk
index 125b1c61fd..addaa5f528 100644
--- a/package/rockchip-mali/rockchip-mali.mk
+++ b/package/rockchip-mali/rockchip-mali.mk
@@ -4,82 +4,220 @@
 #
 ################################################################################
 
-# Full sha1 is 721653b5b3b525a4f80d15aa7e2f9df7b7e60427, but we use the
-# "mirrors" repository, which names the top-level directory "mirrors-VERSION"
-# while the original was the "libmali" repository which named the top-level
-# directory "libmali-VERSION". Hence the content changes, and thus the hash
-# changes.
-# To avoid conflict with the old tarball on s.b.o. used by older versions of
-# Buildroot, we can't use the same filename for the generated archive, so we
-# drop the last char in the commit hash.
-ROCKCHIP_MALI_VERSION = 721653b5b3b525a4f80d15aa7e2f9df7b7e6042
-ROCKCHIP_MALI_SITE = $(call github,JeffyCN,mirrors,$(ROCKCHIP_MALI_VERSION))
+# The libraries that are no longer provided come from the last revision
+# that provides them.
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R14P0)$(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_RXP0)$(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G2P0)$(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G2P0)$(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_R25P0)$(BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G6P0),y)
+ROCKCHIP_MALI_REV = 968a49083754f4c63ae02c4c54f866cb8c83d661
+ROCKCHIP_MALI_OLD_REV = y
+else
+ROCKCHIP_MALI_REV = 34f626298b0e8f884545365b66bb47678266e8d7
+endif
+
+ifeq ($(BR2_aarch64),y)
+ROCKCHIP_MALI_ARCH = aarch64
+ROCKCHIP_MALI_ARCH_DIR = aarch64-linux-gnu
+else
+ROCKCHIP_MALI_ARCH = arm
+ROCKCHIP_MALI_ARCH_DIR = arm-linux-gnueabihf
+endif
+
+# The repository contains all the libraries for all the GPUs, so it is
+# huge: only download the selected library. As the files have the same
+# name for all the architectures and revisions, the version includes the
+# architecture, to get one hash file per revision and architecture, and
+# they are downloaded in a directory per version.
+ROCKCHIP_MALI_VERSION = $(ROCKCHIP_MALI_REV)-$(ROCKCHIP_MALI_ARCH)
+ROCKCHIP_MALI_DL_SUBDIR = rockchip-mali-$(ROCKCHIP_MALI_VERSION)
+ROCKCHIP_MALI_RAW_SITE = https://raw.githubusercontent.com/JeffyCN/mirrors/$(ROCKCHIP_MALI_REV)
+ROCKCHIP_MALI_SITE = $(ROCKCHIP_MALI_RAW_SITE)/lib/$(ROCKCHIP_MALI_ARCH_DIR)
+ROCKCHIP_MALI_SOURCE = libmali-$(ROCKCHIP_MALI_GPU)-$(ROCKCHIP_MALI_PLATFORM).so
+ROCKCHIP_MALI_EXTRA_DOWNLOADS = \
+	$(ROCKCHIP_MALI_RAW_SITE)/END_USER_LICENCE_AGREEMENT.txt
 ROCKCHIP_MALI_LICENSE = Proprietary
 ROCKCHIP_MALI_LICENSE_FILES = END_USER_LICENCE_AGREEMENT.txt
 ROCKCHIP_MALI_INSTALL_STAGING = YES
-ROCKCHIP_MALI_DEPENDENCIES = host-patchelf libdrm
+ROCKCHIP_MALI_DEPENDENCIES = libdrm mesa3d-headers
 ROCKCHIP_MALI_PROVIDES = libegl libgles libgbm
 
-ROCKCHIP_MALI_LIB = libmali-bifrost-g31-rxp0$(ROCKCHIP_MALI_SUFFIX).so
-ROCKCHIP_MALI_PKGCONFIG_FILES = egl gbm glesv2 mali
-ROCKCHIP_MALI_ARCH_DIR = $(if $(BR2_arm)$(BR2_armeb),arm-linux-gnueabihf,aarch64-linux-gnu)
-ROCKCHIP_MALI_HEADERS = EGL FBDEV GLES GLES2 GLES3 KHR gbm.h
+# Library name and GBM API version it provides
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R14P0),y)
+ROCKCHIP_MALI_MIDGARD_DDK = r14p0
+else
+ROCKCHIP_MALI_MIDGARD_DDK = r18p0
+endif
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R1P1),y)
+ROCKCHIP_MALI_GPU = utgard-400-r7p0-r1p1
+ROCKCHIP_MALI_GBM_VERSION = 17.1.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R3P0),y)
+ROCKCHIP_MALI_GPU = utgard-400-r7p0-r3p0
+ROCKCHIP_MALI_GBM_VERSION = 10.4.0
+# The library is linked with libffi.so and libcrypto.so, although it
+# uses none of their symbols.
+ROCKCHIP_MALI_DEPENDENCIES += libffi openssl
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_450),y)
+ROCKCHIP_MALI_GPU = utgard-450-r7p0
+ROCKCHIP_MALI_GBM_VERSION = 17.1.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X_R0P0),y)
+ROCKCHIP_MALI_GPU = midgard-t76x-$(ROCKCHIP_MALI_MIDGARD_DDK)-r0p0
+ROCKCHIP_MALI_GBM_VERSION = 10.4.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X_R1P0),y)
+ROCKCHIP_MALI_GPU = midgard-t76x-$(ROCKCHIP_MALI_MIDGARD_DDK)-r1p0
+ROCKCHIP_MALI_GBM_VERSION = 10.4.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X),y)
+ROCKCHIP_MALI_GPU = midgard-t86x-$(ROCKCHIP_MALI_MIDGARD_DDK)
+ROCKCHIP_MALI_GBM_VERSION = 10.4.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_RXP0),y)
+ROCKCHIP_MALI_GPU = bifrost-g31-rxp0
+ROCKCHIP_MALI_GBM_VERSION = 10.4.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G2P0),y)
+ROCKCHIP_MALI_GPU = bifrost-g31-g2p0
+ROCKCHIP_MALI_GBM_VERSION = 17.1.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G24P0),y)
+ROCKCHIP_MALI_GPU = bifrost-g31-g24p0
+ROCKCHIP_MALI_GBM_VERSION = 21.3.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0),y)
+ROCKCHIP_MALI_GPU = bifrost-g52-g24p0
+ROCKCHIP_MALI_GBM_VERSION = 21.3.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G13P0),y)
+ROCKCHIP_MALI_GPU = bifrost-g52-g13p0
+ROCKCHIP_MALI_GBM_VERSION = 17.1.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G2P0),y)
+ROCKCHIP_MALI_GPU = bifrost-g52-g2p0
+ROCKCHIP_MALI_GBM_VERSION = 17.1.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_R25P0),y)
+ROCKCHIP_MALI_GPU = bifrost-g52-r25p0
+ROCKCHIP_MALI_GBM_VERSION = 17.1.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310),y)
+ROCKCHIP_MALI_GPU = valhall-g310-g29p1
+ROCKCHIP_MALI_GBM_VERSION = 21.3.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0),y)
+ROCKCHIP_MALI_GPU = valhall-g610-g24p0
+ROCKCHIP_MALI_GBM_VERSION = 21.3.0
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G6P0),y)
+ROCKCHIP_MALI_GPU = valhall-g610-g6p0
+ROCKCHIP_MALI_GBM_VERSION = 17.1.0
+endif
 
-# We need to create:
-# - The symlink that matches the library SONAME (libmali.so.1)
-# - The .so symlinks needed at compile time by the compiler (*.so)
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610),y)
+ROCKCHIP_MALI_EXTRA_DOWNLOADS += \
+	$(ROCKCHIP_MALI_RAW_SITE)/firmware/g610/mali_csffw.bin
+# mali-valhall-driver looks for the firmware under a name that starts
+# with its own release name.
+define ROCKCHIP_MALI_INSTALL_FIRMWARE
+	$(INSTALL) -D -m 0644 $(@D)/mali_csffw.bin \
+		$(TARGET_DIR)/lib/firmware/mali_csffw.bin
+	$(if $(BR2_PACKAGE_MALI_VALHALL_DRIVER),
+		ln -sf mali_csffw.bin \
+			$(TARGET_DIR)/lib/firmware/$(MALI_VALHALL_DRIVER_FIRMWARE))
+endef
+endif
+
+# In the old revision, the libraries include GBM without saying so, and
+# the ones without OpenCL are named differently.
+ifeq ($(ROCKCHIP_MALI_OLD_REV),y)
+ROCKCHIP_MALI_GBM_SUFFIX =
+ROCKCHIP_MALI_NO_OPENCL_PREFIX = $(if $(BR2_PACKAGE_ROCKCHIP_MALI_NO_OPENCL),without-cl-)
+else
+ROCKCHIP_MALI_GBM_SUFFIX = -gbm
+ROCKCHIP_MALI_NO_OPENCL_PREFIX = $(if $(BR2_PACKAGE_ROCKCHIP_MALI_NO_OPENCL),nocl-)
+endif
+
+ROCKCHIP_MALI_PKGCONFIG_FILES = egl glesv1_cm glesv2 gbm mali
 ROCKCHIP_MALI_LIB_SYMLINKS = \
-	libmali.so.1 \
-	libMali.so \
-	libEGL.so \
-	libgbm.so \
-	libGLESv1_CM.so \
-	libGLESv2.so
-
-ifeq ($(BR2_PACKAGE_WAYLAND),y)
-ROCKCHIP_MALI_SUFFIX = -wayland-gbm
+	libmali.so \
+	libEGL.so libEGL.so.1 \
+	libGLESv1_CM.so libGLESv1_CM.so.1 \
+	libGLESv2.so libGLESv2.so.2 \
+	libgbm.so libgbm.so.1
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_WAYLAND),y)
+ROCKCHIP_MALI_PLATFORM = $(ROCKCHIP_MALI_NO_OPENCL_PREFIX)wayland$(ROCKCHIP_MALI_GBM_SUFFIX)
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_X11),y)
+ROCKCHIP_MALI_PLATFORM = x11$(ROCKCHIP_MALI_GBM_SUFFIX)
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_X11_WAYLAND),y)
+ROCKCHIP_MALI_PLATFORM = x11-wayland-gbm
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_DUMMY),y)
+ROCKCHIP_MALI_PLATFORM = $(ROCKCHIP_MALI_NO_OPENCL_PREFIX)dummy-gbm
+else ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_DUMMY_WAYLAND),y)
+ROCKCHIP_MALI_PLATFORM = dummy-wayland-gbm
+else
+ROCKCHIP_MALI_PLATFORM = gbm
+endif
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_WAYLAND)$(BR2_PACKAGE_ROCKCHIP_MALI_X11_WAYLAND)$(BR2_PACKAGE_ROCKCHIP_MALI_DUMMY_WAYLAND),y)
+ROCKCHIP_MALI_DEPENDENCIES += wayland
+# The library provides its own wayland-egl implementation
 ROCKCHIP_MALI_PKGCONFIG_FILES += wayland-egl
 ROCKCHIP_MALI_LIB_SYMLINKS += libwayland-egl.so
-ROCKCHIP_MALI_DEPENDENCIES += wayland
+endif
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_X11)$(BR2_PACKAGE_ROCKCHIP_MALI_X11_WAYLAND),y)
+ROCKCHIP_MALI_DEPENDENCIES += libxcb xlib_libX11
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_UTGARD),y)
+ROCKCHIP_MALI_DEPENDENCIES += \
+	xlib_libXau xlib_libXdamage xlib_libXdmcp xlib_libXext xlib_libXfixes
+endif
 else
-ROCKCHIP_MALI_SUFFIX = -gbm
+# Without X11, the EGL headers must not include the X11 ones
+ROCKCHIP_MALI_EGL_CFLAGS = -DEGL_NO_X11
+endif
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_UTGARD),y)
+# The Utgard libraries look for libMali.so
+ROCKCHIP_MALI_LIB_SYMLINKS += libMali.so
 endif
 
-define ROCKCHIP_MALI_INSTALL_CMDS
-# 	Install the library
-	$(INSTALL) -D -m 0755 \
-		$(@D)/lib/$(ROCKCHIP_MALI_ARCH_DIR)/$(ROCKCHIP_MALI_LIB) \
-		$(1)/usr/lib/$(ROCKCHIP_MALI_LIB)
-
-# 	Ensure it has a proper soname
-	$(HOST_DIR)/bin/patchelf --set-soname libmali.so.1 \
-		$(1)/usr/lib/$(ROCKCHIP_MALI_LIB)
-
-#	Generate and install the .pc files
-	mkdir -p $(1)/usr/lib/pkgconfig
-	$(foreach pkgconfig,$(ROCKCHIP_MALI_PKGCONFIG_FILES), \
-		sed -e 's%@CMAKE_INSTALL_LIBDIR@%lib%;s%@CMAKE_INSTALL_INCLUDEDIR@%include%' \
-			$(@D)/pkgconfig/$(pkgconfig).pc.cmake > \
-			$(1)/usr/lib/pkgconfig/$(pkgconfig).pc
-	)
-
-#	Install all headers
-	$(foreach d,$(ROCKCHIP_MALI_HEADERS), \
-		cp -dpfr $(@D)/include/$(d) $(1)/usr/include/
-	)
-
-#	Create symlinks
-	$(foreach symlink,$(ROCKCHIP_MALI_LIB_SYMLINKS), \
-		ln -sf $(ROCKCHIP_MALI_LIB) $(1)/usr/lib/$(symlink)
-	)
+ROCKCHIP_MALI_PC_VERSION_egl = 7.10
+ROCKCHIP_MALI_PC_VERSION_glesv1_cm = 7.10
+ROCKCHIP_MALI_PC_VERSION_glesv2 = 7.10
+ROCKCHIP_MALI_PC_VERSION_gbm = $(ROCKCHIP_MALI_GBM_VERSION)
+ROCKCHIP_MALI_PC_VERSION_wayland-egl = 18.1.0
+ROCKCHIP_MALI_PC_VERSION_mali = 1.9.0
+ROCKCHIP_MALI_PC_CFLAGS_egl = $(ROCKCHIP_MALI_EGL_CFLAGS)
+
+define ROCKCHIP_MALI_EXTRACT_CMDS
+	$(foreach f,$(ROCKCHIP_MALI_SOURCE) $(notdir $(ROCKCHIP_MALI_EXTRA_DOWNLOADS)),\
+		cp $(ROCKCHIP_MALI_DL_DIR)/$(f) $(@D)/$(sep))
 endef
 
-define ROCKCHIP_MALI_INSTALL_TARGET_CMDS
-	$(call ROCKCHIP_MALI_INSTALL_CMDS,$(TARGET_DIR))
+define ROCKCHIP_MALI_INSTALL_LIBS
+	$(INSTALL) -D -m 0755 $(@D)/$(ROCKCHIP_MALI_SOURCE) \
+		$(1)/usr/lib/$(ROCKCHIP_MALI_SOURCE)
+	$(foreach l,libmali.so.1 $(ROCKCHIP_MALI_LIB_SYMLINKS),\
+		ln -sf $(ROCKCHIP_MALI_SOURCE) $(1)/usr/lib/$(l)$(sep))
 endef
 
 define ROCKCHIP_MALI_INSTALL_STAGING_CMDS
-	$(call ROCKCHIP_MALI_INSTALL_CMDS,$(STAGING_DIR))
+	$(call ROCKCHIP_MALI_INSTALL_LIBS,$(STAGING_DIR))
+	mkdir -p $(STAGING_DIR)/usr/lib/pkgconfig
+	$(foreach pc,$(ROCKCHIP_MALI_PKGCONFIG_FILES),\
+		sed -e 's%@NAME@%$(pc)%' \
+			-e 's%@VERSION@%$(ROCKCHIP_MALI_PC_VERSION_$(pc))%' \
+			-e 's%@CFLAGS@%$(ROCKCHIP_MALI_PC_CFLAGS_$(pc))%' \
+			$(ROCKCHIP_MALI_PKGDIR)/rockchip-mali.pc.in \
+			> $(STAGING_DIR)/usr/lib/pkgconfig/$(pc).pc$(sep))
+endef
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_MALI_VULKAN),y)
+define ROCKCHIP_MALI_INSTALL_VULKAN_ICD
+	mkdir -p $(TARGET_DIR)/usr/share/vulkan/icd.d
+	printf '%s\n' \
+		'{' \
+		'  "file_format_version" : "1.0.0",' \
+		'  "ICD" : {' \
+		'    "library_path" : "libmali.so.1",' \
+		'    "api_version" : "1.3.276"' \
+		'  }' \
+		'}' \
+		> $(TARGET_DIR)/usr/share/vulkan/icd.d/mali.json
+endef
+endif
+
+define ROCKCHIP_MALI_INSTALL_TARGET_CMDS
+	$(call ROCKCHIP_MALI_INSTALL_LIBS,$(TARGET_DIR))
+	$(ROCKCHIP_MALI_INSTALL_FIRMWARE)
+	$(ROCKCHIP_MALI_INSTALL_VULKAN_ICD)
 endef
 
 $(eval $(generic-package))
diff --git a/package/rockchip-mali/rockchip-mali.pc.in b/package/rockchip-mali/rockchip-mali.pc.in
new file mode 100644
index 0000000000..a6d377d039
--- /dev/null
+++ b/package/rockchip-mali/rockchip-mali.pc.in
@@ -0,0 +1,10 @@
+prefix=/usr
+exec_prefix=${prefix}
+libdir=${prefix}/lib
+includedir=${prefix}/include
+
+Name: @NAME@
+Description: Mali GPU user-space binary driver
+Version: @VERSION@
+Libs: -L${libdir} -lmali
+Cflags: -I${includedir} @CFLAGS@
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
