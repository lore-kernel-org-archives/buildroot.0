Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C2C606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 07:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZGeBIKCx;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=HRMsOMMM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64AD780BCE;
	Tue, 22 Dec 2026 07:53:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OSaPeMS918Xe; Tue, 22 Dec 2026 07:53:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 53BE280DB3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797926030;
	b=IVi7EmktDVPTb1Ejj2SH4l5rkHAKL9YEV9crD+fL3pz5YApFXsWZj7a+1xSZPgd/nJQn
	 fAXGA7yO1d5jTkBc6yXanT8xR95eUbin+52700AQq6PbSAZsZhLy/CSnKTOqiY05rIWMD
	 Pgqs7t4gTbVUxMnw/hI7ScDtihzesJHTZYd3cK51zZ1bqUhU+wgqFznobFZ7e+MXVwEVO
	 affoWoRnoRmHBUJGiJy89Hf8VeOoxRXl/0AIhoY6l9UNo1ossV438HuVQuJmdnP/tzWj1
	 gAPn8iNQfWISXIserJDwHcqNvO4o1KbynFRcDmrMpb8RxjslRtkdn7ZlUHCgdepuWbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797926030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Cbkhi9ELnsL4/0ipNQE/1IoY2mi+Ngz0+7kJYjVDPcw=;
	b=bkEtH+1dv04F8i2rvd00BItsVoqiYVIIrdF5nMCadDefKQ/KE8799JccpUzYcFn32MZH
	 kcs6x/R1J/WWQDcOz0Y3roiGg37/I/UDHLzpMsrDmC9RvJIrERm1++qmg7n0wWd44VTD8
	 PJe60hBtqhffqTkk9GpeJkPOOIVuOyCX6dmXDMQqGWJ2Z8AtpUB4WkM5QH7l4QurmowPL
	 /L/3Sg4RLggkKvHQRWaQOhvaXpfiZXSWalfroONRAn9JA2guIuZ8OGOjSqAC8qWeJQNfH
	 K4yCzeOj9/DroOHgUJiHwuUZs3SgMQ2AcTe8yM5zSSqXkMiPp4RInoyda6dXNDI5Liw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=HRMsOMMM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797926030;
	bh=Cbkhi9ELnsL4/0ipNQE/1IoY2mi+Ngz0+7kJYjVDPcw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZGeBIKCxn+lMl0pT9s9YykpU14M1v0vNWLN37A/0li7CLs1fGSQOuwPTqEP196UFq
	 vdiayZbZG1VZeMP2nbwgbBIuNRjJAWebM6lB5Ey0VILzM82c4EddQ9p1r/bVNHimU6
	 X2mI/01V+awqYmjd41Gk7UPisOo4wOXWQ9Vi0me4KOKjYiYbac1/fjPvPfl031923e
	 1x4j+SVar0SOOUUCLT9jVaylge1Z1bWt4BawVFW6Ey9ACAFNLp5AHBtVRFKLdCXJAA
	 oDeSraa7sgeAra8zgBP1m3dfLy7aFg2ZF6okN4DY+JKhO7nhC4YPSyulgCTtm0EH3b
	 8xAD67VPj1TjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53BE280DB3;
	Tue, 22 Dec 2026 07:53:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 81D771A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:53:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 73CC980DB3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:53:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wpO9RYZiRKk for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 07:53:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0ECF980BCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=HRMsOMMM
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0ECF980BCE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797926022;
 bh=sPym3Z/33Yu4nepCIO3h988j22jtLBwrkBPqc9mtS20=;
 h=From:To:Cc:Subject:Date:From;
 b=HRMsOMMMQnBur3kkLBLgWn97FgKBAkwJcgJCAP+cyvIVVU7cgP76iv7GE2FTgl14r
 Ia+RAn5E4fxzuD9UKIDad8gNBVn9Y1UPGZWgAu2ukn2GM1z3+z7Q/9sod3iliAe3bH
 v6NwmluDuytNfOLJPRXWh+nrL5lOQOBMP2J7dPMdlwCssw4WpwegCM+UHhACYK3pfb
 582KIxlgLDVPoPUMBMPhyUCPvtyuVTg5kNcleNfHLYa9jxX1aHMnQq2fS4Bm6e63j7
 SHlmPciKxru5VQItl4fHBR7IWGkjdQ+PP++7cKDbixss5SmdXJ/T0jlpG+8EkwGhEG
 d+j+rO++USr3w==
X-KAS-Sym: v3:f51bdf72230551df:s6SSDuk0ErX8XFE6dM0DBD8L32b+rQVHbBWwRdNRyZUmI
 /iYKnCYbJcIOvaMgJrl0u1m2QvZmOp2O2qSF9d7sD2KT3S7dbO5oDfTDz4Jf4+TBHUFh+97Ymlc
 DMRvN54658JFLAt9cfBh4v4NfHQUxso/hyPXAYIMDyZLeLC6tWIu0J59GSBvLIYj9s9QmrLTxwV
 Rh/YmQ4SIgec/FhSznP4E6hxmiJF0iy7bQkSZ4jMlMQK69kfZ7LQnLbAjkdVkMGbVmEBmYKW3Rp
 5VI2xocYEuqqg5Nz0CepRSxJmBy9xOjEcPdensCeSYNrX0cHPngIQOQ1XITFIblBAkfOF99Q==:
 F9b+qaNd2+ibox5ukllVwmOC+O5Zx7T2jo2HQHcR8G0imkLyVmjHgK1hYRB29azHzdy+T/AsBW/
 48dAIq6KfrkVyq96S0+Ep/DDyVkKlVY63k2xYKJC9KN/eVD7F24ucnGGHXDxAuuJCM9srkhIv1l
 9VVxGrwc1Ni6NzhhK/A/8BPRExI93FXthL149A9FW7V5DAivU58N3rvr717b8FFzGT0gzIXmXmD
 xH+MB2ebFMKD94xhNk6+MbgAKTypVQgwSLQOOFeLHmm4KL3f4mHYBmMip4quhM6SdNkUbWlUhFM
 vKB39jPX8sL9FW7Bd14QdNEuIKc0H7mgg5YkNlzHfxqHgDlnpYL3hBYXK2QiYVWf/E1zFW+A8vQ
 fmNXZN94yrY32b6YPR7+lwPe1zsQOPd27g6f1U4S3RKjrXgI7hMAY07xBvttBKQ2kmAuQlXMvnv
 K4Ak92eExM8Fy4xA2EPe/gN1s7sPFc7KCSDA+Cl+IA2lFtajijW4TRYPfRksK9F1u+efsPu10kd
 kGUSxKkqe7AaInG6RTmlfqvNGv/l+eUiXkRnN1wXj2zKvA4NMvxjhfBAvYvbc5BFjKHg1SY+hWL
 VrlblMpOLxsNbNyjJebUbMNfWAeKMQh6THAbX6VHbqo5U9kkCnbFApG/jZSR
Received: from fli4l.lan.fli4l (p54a1ba9d.dip0.t-ipconnect.de [84.161.186.157])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 3F9C1A4C3191;
 Tue, 22 Dec 2026 08:53:42 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55214)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfugn-000000006E3-2mzv;
 Tue, 22 Dec 2026 08:53:41 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Tue, 22 Dec 2026 08:53:41 +0100
Message-ID: <20261222075341.21626-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/{mesa3d,
 mesa3d-headers}: bump version to 26.3.3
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://lists.freedesktop.org/archives/mesa-announce/2026-December/000879.html

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/bbe9642e15d42b5641c3a4a10b47393d9df03445

 package/mesa3d-headers/mesa3d-headers.mk | 2 +-
 package/mesa3d/mesa3d.hash               | 6 +++---
 package/mesa3d/mesa3d.mk                 | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/mesa3d-headers/mesa3d-headers.mk b/package/mesa3d-headers/mesa3d-headers.mk
index 29e123241f..b703b0b8df 100644
--- a/package/mesa3d-headers/mesa3d-headers.mk
+++ b/package/mesa3d-headers/mesa3d-headers.mk
@@ -12,7 +12,7 @@ endif
 
 # Not possible to directly refer to mesa3d variables, because of
 # first/second expansion trickery...
-MESA3D_HEADERS_VERSION = 26.3.2
+MESA3D_HEADERS_VERSION = 26.3.3
 MESA3D_HEADERS_SOURCE = mesa-$(MESA3D_HEADERS_VERSION).tar.xz
 MESA3D_HEADERS_SITE = https://archive.mesa3d.org
 MESA3D_HEADERS_DL_SUBDIR = mesa3d
diff --git a/package/mesa3d/mesa3d.hash b/package/mesa3d/mesa3d.hash
index 88fa090a77..cd4d21fca8 100644
--- a/package/mesa3d/mesa3d.hash
+++ b/package/mesa3d/mesa3d.hash
@@ -1,6 +1,6 @@
-# From https://lists.freedesktop.org/archives/mesa-announce/2026-December/000878.html
-sha256  a517285df253e605b5f5cb3ed600c2b2d44540e32ce46aa118d244bec89b103d  mesa-26.3.2.tar.xz
-sha512  5310730e3f3e4b8c258667dc0d38cb363da9ba29898ab20f47616e229817ca023ba6b2e660abf4392f72911e3211320d36ead699d09a615b3316060cbfd3b31a  mesa-26.3.2.tar.xz
+# From https://lists.freedesktop.org/archives/mesa-announce/2026-December/000879.html
+sha256  36d5dd6f96244ceb3ab27e93cd20da63c8c57800151d032955d4d7adc81df025  mesa-26.3.3.tar.xz
+sha512  cdf57f90f9bec7e9d6480cbce6f449652916c48ff5279cea79ebda1c0e373f5e83044c73fe54555ef36e4a5bfa37ba8864b91726e10d3005a30003c7b6b7760d  mesa-26.3.3.tar.xz
 # License
 sha256  0d1a0472ecc81830e75c20d59b0ea02841e3db21255e0ebad97ab682c54d6615  docs/license.rst
 sha256  323c587d0ccf10e376f8bf9a7f31fb4ca6078105194b42e0b1e0ee2bc9bde71f  licenses/MIT
diff --git a/package/mesa3d/mesa3d.mk b/package/mesa3d/mesa3d.mk
index 2e451601d1..7858922979 100644
--- a/package/mesa3d/mesa3d.mk
+++ b/package/mesa3d/mesa3d.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # When updating the version, please also update mesa3d-headers
-MESA3D_VERSION = 26.3.2
+MESA3D_VERSION = 26.3.3
 MESA3D_SOURCE = mesa-$(MESA3D_VERSION).tar.xz
 MESA3D_SITE = https://archive.mesa3d.org
 MESA3D_LICENSE = MIT, SGI, Khronos
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
