Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E3F606A687
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aTj2mTyU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD2C360874;
	Thu, 10 Dec 2026 19:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Esz3DvAfbynP; Thu, 10 Dec 2026 19:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CCAF860B27
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932480;
	b=F0RDtLI7IvbDvEeqLs4QesmVY5t+nNB/pDAh+hr5hYMf2cQwEhLcK3oMhEGBYWO7R7bG
	 Wc/OghsWrdPJdw6L95Tz9sEYg9f5aocYw7ksvQ82fg5koXqrWt1tquzPy2g808sYXf/tD
	 DjpaXAI6oPq3W/ca4GwijcljupT+e5CTRPIN6VXxghgeD5YBf56Up7BP+mKLGgrv1kBLf
	 0iePVipWybonYXVN0bwVByQtF5IHEgW7myKMgpZRtAP1rmyCSJSbmO5lswUYoFsME+Oiu
	 nOAU7C2E5q26R1tYT0VP2iSkjdFETHRFuOzCIRrNZTYg0ghhaJl6xgIB9yZ79XjUCdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:Message-Id:MIME-Version:X-B4-Tracking:
	 X-Change-ID:To:X-Mailer:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Os8wtisOnDmGjp5q8DWEVqqaPe9vVFuu8OvVM3e4XCQ=;
	b=ZWylp0OK1ulelN8VVZBmkjoJODoeenBYDbX/g3tWiAz6YOHG4wgtSsvCS6gPa7r+BQaQ
	 ut5SoTbf/V2vvDRFUmt+J247QKacaqiXejGyI9tyLX1KCu2L2U5BCCs1kIbY4hk2KGaMx
	 uHNWLP+JJFX9jpNGQaZI9zBfiJ9We3igK92DgRvFofg1l3E/haj4kVtBeOQJf2z/1QrYl
	 Bcl94HSYhSpnmJEY5wHcnZAvpPWErxW1LlOfDr7VQfSCLJEzTnDe+vpYZdueN0cmdW3lc
	 MpicKDbvLZ59Ait16UtJ7u9tujBb6xttaXgsTFEifhsOXEUFyEx4xvycAgD49W7GofA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796932480;
	bh=Os8wtisOnDmGjp5q8DWEVqqaPe9vVFuu8OvVM3e4XCQ=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=aTj2mTyUA9n0Q1WOStfOzQU/AHcgDityJVdRL+jRx6ZL+Hhwv7JL+fZusstH8cfYj
	 jJV+J0/nujDe9pAdY60uwrTS9/lxFOfm0FngRkpMLzTQblhSNfl4sO/kfdqqswufLR
	 bX8TTW86uFBc++/BXVAOqFkrQd9jMfeicR5mKma1RXhLNJ//FqYbWka8Q+EMJAiqm0
	 SzYQwNETEUDhUB9IK7dsUsDoAtHur2UUYSNWTpNHWYr99Cete/MTt823jdVVBU/XzL
	 7dDI0Dtrv8kVMR/9n5gRwCrCIfDgnCxtDbcglBjHuy2aEWHpZBlFek9WBUztPMghsE
	 rj80NEfcH+ibA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCAF860B27;
	Thu, 10 Dec 2026 19:54:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E20CB426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9D09660B27
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rHCMyO4qJQ3C for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC96460874
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=luca.ceresoli@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CC96460874
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9AE9F4E41961;
 Thu, 10 Dec 2026 19:54:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6EDE360861;
 Thu, 10 Dec 2026 19:54:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5586D11ED06AC; Thu, 10 Dec 2026 20:54:26 +0100 (CET)
Date: Thu, 10 Dec 2026 20:54:08 +0100
Message-Id: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE2iLRKuIhYtg7FAOiUScXfF8
 i3+v0DIMwnUyQWeDhZelwiVJtBNdhkJuY8GnelSaZVhYJTxxH3rbSBB5xwWVV5oY02pyEAMN08
 Dn9+0aX/L7mbqwnuC+34AfX81u3YAAAA=
X-Change-ID: 20261210-ti-sgx-updates-bbb-594523a361e3
To: buildroot@buildroot.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 0/5] Upgrade TI AM335x GPU support to latest
 TISDK versions
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Luca Ceresoli via buildroot <buildroot@buildroot.org>
Reply-To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?utf-8?q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series upgrades the software components to support the TI AM335x GPU,
such as the one on the BeagleBone Black.

The ti-sgx-km and ti-sgx-um packages in their newer versions are not
sufficient anymore to make the GPU work. A mesa3d fork by TI is now
necessary to provide the userspace libraries, so add it as a new package
called mesa3d-pvr.

Also add a few improvements to the beaglebone defconfig so that it is ready
to support the GPU out of the box by simply enabling the needed packages:
ti-sgx-km, ti-sgx-um and mesa3d-pvr.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
Luca Ceresoli (5):
      package/ti-sgx-um: remove stale target hook
      package/mesa3d-pvr: new package
      package/ti-sgx-{km, um}: bump to TISDK 11 versions
      configs/beaglebone: linux: enable fragment for GPU
      configs/beaglebone: add workaround patch to let glmark2-es2-drm run on the TI SGX driver

 .checkpackageignore                                |   2 -
 ...rst-config-when-no-config-scores-positive.patch |  48 ++++++++++
 configs/beaglebone_defconfig                       |   1 +
 package/Config.in                                  |   1 +
 ...Update-lp_bld_misc.cpp-to-support-llvm-19.patch |  39 ++++++++
 .../0001-drisw-fix-build-without-dri3.patch        |  58 ++++++++++++
 .../0001-gallium-Fix-build-with-llvm-17.patch      |  41 +++++++++
 ...vm-Call-StringMapIterator-from-llvm-scope.patch |  32 +++++++
 ...on-misdetects-64bit-atomics-on-mips-clang.patch |  26 ++++++
 ...-check-for-all-linux-host_os-combinations.patch |  44 +++++++++
 ...ext-don-t-try-zink-if-not-enabled-in-mesa.patch |  42 +++++++++
 package/mesa3d-pvr/Config.in                       |  88 ++++++++++++++++++
 package/mesa3d-pvr/mesa3d-pvr.hash                 |   4 +
 package/mesa3d-pvr/mesa3d-pvr.mk                   | 100 +++++++++++++++++++++
 package/mesa3d-pvr/series                          |   7 ++
 package/ti-sgx-km/ti-sgx-km.hash                   |   5 +-
 package/ti-sgx-km/ti-sgx-km.mk                     |  28 +++---
 .../0001-Makefile-do-not-install-init-script.patch |  39 --------
 package/ti-sgx-um/Config.in                        |  24 -----
 package/ti-sgx-um/S80ti-sgx                        |  56 ------------
 package/ti-sgx-um/ti-sgx-um.hash                   |   2 +-
 package/ti-sgx-um/ti-sgx-um.mk                     |  31 +++----
 22 files changed, 566 insertions(+), 152 deletions(-)
---
base-commit: 6cb49645753b2b629915222cf377f587cebcc489
change-id: 20261210-ti-sgx-updates-bbb-594523a361e3

Best regards,
--  
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
