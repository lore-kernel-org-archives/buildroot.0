Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EC8606A323
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 18:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cBTg5Xk0;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nMfOemOn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E460E60F79;
	Thu, 17 Dec 2026 18:01:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L7a66-5UFSzv; Thu, 17 Dec 2026 18:01:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1254606DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797530497;
	b=fK9j2YtijokwRiOb6sAKTvGWQKBfSh7aUL4+fZaQgsnr+srFvfHRimnimH4SQ5RMW/js
	 kBZTfDsEfAelmGCnXD1Cy3uLxijvz2RcM1aiBFQanVkR/yblcTjzzDxWlMj7ba2iY4yRE
	 PBOqQL8PqiIsxycMuPIux+TfAyFNf3FpRGhvPJDCvMqYxsqC8Clw7Ab6bvltBE5FUSN1U
	 5jHTtgr4M+cT6LPRnnvY1OXb8ta3Ixivifx18mw8GcHA2JjsZYqXHhNljAuTMtUHGOiuZ
	 S8rh/f8KBqeG04mw+AcTh6qFv/vcIn2vEEIEyRcwZ4xP9kb4bv8SYBGmkOKuV8G7ekw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797530497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=y9JkMcCMo1iQvnWlJrt1uxcSR8ryJEV0QYp/sfSNGWU=;
	b=iQgpo4UuLtB4ZmBKB6dH/DzM71u47Tzte2r5VCribiORKdtF4PzcHLfisr0m1yas1hX2
	 ulv9OfUfXBpguUpDiG07kQYOC6dtZEPSxS43u4L7DMXz2THs1Kaapu0//Xja0uiMz4kkn
	 fHVUU/sLVI+lvJwRoB5DDtQ4HUF86q6AbybMtvzuy83FIji8OWcN7Sewba9+r3wSaUNI/
	 +Kf7n5Spnl9BAAVx8+tfAFPLQIsP6jpWXDdF+dCJgrtABNXL287/adJYSsbVQmAOJoA5T
	 mE48CMP2NFu1ifnueHgexjGyI1me5Lzcb4+Zxtzp72DzHQs2odJupjY4vHwoY+Frblw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nMfOemOn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797530497;
	bh=y9JkMcCMo1iQvnWlJrt1uxcSR8ryJEV0QYp/sfSNGWU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cBTg5Xk0T7fWgeL6sgwIAe2SO1NGTD8ET3xJA+TE8FyDVD1KKYpnthnlm46ei0JFA
	 6eVHvpATIEHTnE7qqvmWPI+V6XMOIOpEbUgvb/H35bKru1hMj3Bh1ZnroJ4ESN/sxP
	 NSj+psC28GeiXlvvTRv1hioHiILsP5TemtY4AnMFhoFiM5v0WEmWyUNgEOJhQ+NsPu
	 rZE5VUZyYV0uz72f+3NEyJKEGqaadyCglmErlzquUEJwEKpkwgp5jT1ZYtV3+6bsRN
	 EBEAKcV6oLsKTAVwgOoghpC8x/oH9pkJVcnbiNUJ/ed9Kx7mvqR/H7WzSfet3MaOZ+
	 1TD+edtqzDYfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1254606DA;
	Thu, 17 Dec 2026 18:01:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CC3FD7
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 18:01:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8E927606BF
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 18:01:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kS8H4cFl0ZUb for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 18:01:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 306ED606D3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=nMfOemOn
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 306ED606D3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 18:01:32 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id eFnFxbQ3c7fl5eFnFxpCJ4; Thu, 17 Dec 2026 19:01:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797530489; bh=5vEeBbH5j+ATDtfxAJxmfO430KoFowmHgprfjVTthlI=;
 h=From:To:Subject:Date:MIME-Version;
 b=nMfOemOnMIYDxypPVR21wZwFHWBsrusZr/ASvHmPDFxfETBv3LX4vIiwJ8HBABJBo
 hba4eWMrVFN1e2qO+R02Pn1/zrmnZY5aOhiATsW/PDjB3In6gve4rOVSZZ4qlV5Tm4
 6X/yhFncruxigPrCByfMRgWKRuoNQYjppLH3OksnmQDAzU+Zck5CTkVubVeumy6XBE
 N2rM0HmCH6L3qYc2G4wWHXEv95xxmozDUwbs7vhgrHUwmcFF/E9MQP1T717W7Dh1mR
 aAVOo2FL+jIj/qIsMDQat6B04cKpdoJmvgbXvqv5CuCdK0P1mIDl52NG9ejc+apQ0T
 9zRQ8MFEL8CgQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 17 Dec 2026 19:01:28 +0100
Message-ID: <20261217180128.3224240-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBxEK55L2WtsNj8naHjO/N1z6Uy8RzwFQfEd5h5CRFiWki4/vn4qJstzV02U6rHMEG6ugqQT6gHwdCira7+RQRypoYO7VucaI6gE5xQNAywZVsjdyihh
 yTUdFgz4r9kjddt2fxGAN/hTA/dT0pF1WlhpJUROs7qBNyIcGtY8HRAmr55nH8Q+X6V4BPpZ/XxIJ/OM/2VeumKmTJlmhzTlFlsouybzns0kWrRlB49bORT1
 UPtTpnzMYtVgGm/ZiM1Buzh1Rf5J/29kHHJJv6jEwMI=
Subject: [Buildroot] [PATCH v4] package/mali-driver: bump to version
 2026-12-17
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

Changes since version 2026-04-03:
- fix build failure with Linux >= 5.10.266 and < 5.11
- fix shrinkers registration with Linux >= 6.7: they were refused by
  the kernel ("Must use shrinker_alloc() to dynamically allocate the
  shrinker") and freed with a pointer that was never allocated
- fix workqueue warning with Linux >= 7.2: alloc_workqueue() warns
  with a backtrace if a workqueue is neither WQ_PERCPU nor WQ_UNBOUND
- fix workqueue name longer than WQ_NAME_LEN
- fix mmap() failure with EOVERFLOW on 32-bit kernels, that made
  eglInitialize() of the Mali libraries fail on 32-bit ARM
- add devfreq support, so the GPU clock follows the load and can be
  set through the devfreq governors
- fix the context creation with 52-bit VA arm64 kernels (the default
  of recent kernels), that made libmali fail with "Failed creating base
  context during opening of kernel driver."
- lower the GPU clock around power domain transitions, that made the
  Rockchip PX30 fail to power the GPU domain up ("failed to get ack on
  domain 'gpu'") and panic with an SError at high operating points

https://github.com/bootlin/mali-driver/compare/fd0865346db356f08295df49f96ce0df47ccdd2f...ecf838f4e6a6047ab4c3df1d67d67c3f2a4a79aa

Tested on a Rockchip PX30 EVB (Mali-G31) with Linux 7.3.9 and
glmark2-es2-drm, also with the GPU clock pinned at 480 MHz.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V3->V4:
* bump to the commit that also adds devfreq support and fixes the
  52-bit VA arm64 kernels and the PX30 power domain, so the version
  is now 2026-12-17
* tested on a Rockchip PX30 EVB, V3 was tested on an Asus Tinker Board
  (RK3288, Mali-T760)
V2->V3:
* bump to the commit that also fixes mmap() on 32-bit kernels, which
  the image tested on the Tinker Board already had
V1->V2:
* bump to version 2026-12-14 instead of 2026-10-27, to also get the
  shrinkers and workqueue fixes, so the subject changed from
  "package/mali-driver: fix build failure with Linux >= 5.10.266 and < 5.11"
---
 package/mali-driver/mali-driver.hash | 2 +-
 package/mali-driver/mali-driver.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/mali-driver/mali-driver.hash b/package/mali-driver/mali-driver.hash
index 38fe03f459..d3ea48e422 100644
--- a/package/mali-driver/mali-driver.hash
+++ b/package/mali-driver/mali-driver.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  12623376da6c8a92c5bbbf5e71d8a61f5b88a0c68a17a0dfda26fb64af2fe00e  mali-driver-fd0865346db356f08295df49f96ce0df47ccdd2f.tar.gz
+sha256  a4c04cb6c43a46f6a6566fbbae03e7b94b8554f01d2d07535d7a9d1eb81f2856  mali-driver-ecf838f4e6a6047ab4c3df1d67d67c3f2a4a79aa.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSE
diff --git a/package/mali-driver/mali-driver.mk b/package/mali-driver/mali-driver.mk
index 9fde901bbd..76430c3026 100644
--- a/package/mali-driver/mali-driver.mk
+++ b/package/mali-driver/mali-driver.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MALI_DRIVER_VERSION = fd0865346db356f08295df49f96ce0df47ccdd2f
+MALI_DRIVER_VERSION = ecf838f4e6a6047ab4c3df1d67d67c3f2a4a79aa
 MALI_DRIVER_SITE = $(call github,bootlin,mali-driver,$(MALI_DRIVER_VERSION))
 MALI_DRIVER_DEPENDENCIES = linux
 MALI_DRIVER_LICENSE = GPL-2.0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
