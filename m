Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EDC606A31C
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 14:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=beiYUM51;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=CplBt4IP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F45B4065D;
	Sat, 28 Nov 2026 14:37:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w1Rj4JAA5CM1; Sat, 28 Nov 2026 14:37:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2BAF840684
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795876654;
	b=mXz9Iu5BPbdexkqX7cQ3b2LQhs+mWV3B6rKYDC+Kkuw4vRmopeDvexP9Q+et5zD8zbns
	 5iI1x0y03QNLMcPz8Nsf5Hvxb2Y1qOb4VT9UYFa4nklAbwFR1PwcaIfEGkuUjy1l06k+o
	 0lAaYVjoDuMbSW2f/HLPaUoYwQTQR0vPVR/TiGxYqoeFVLj3uYJ4L58qXYkWh63lpma1m
	 XNbEKiASdEbyTNjxMdc9MX9XY6Sgm5vKufLo8cS1Cir2U8LQ4p58EvheijhjT5Utcghxl
	 w0jRchqBFb7Lwa4dRynADkIlGdUf7MjzVdLTyveag2hpY7YZ7/Dccnk8cIf2EnbEqnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795876654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=d6HQPdmnENnWvt8ily5Zh9gOoPzKcDgtako4rgi4SFI=;
	b=KUywTftXlAgjljE98w1YkpD1SjVd75998BMMuElyEW+Aia8cX6nH3wSOrYw03ClQgA44
	 24S5R2PJwKQuoElcMYXaUMFTprvLrEfjAiW1hx5klOJ4pLrWqXornpuFWuNbTwC2pHAR+
	 5Yxkrlwrt9Hn+H9tcUvgeTr7LGY/J1vT4U4E8wInIS1NARWun5AEZIbM9bzXZ/2rOwf8Z
	 ggItVdWJCbSGf1Z90/h2wrofpH7Fl7ibP5oPIoocZRvHD+J0EVJhhySSmD2Hkwpf+WiP+
	 obd7cwJ2N2dx897+MRbfzDEBiwQ1kZYBRXBadkE7fSKR/jvRgUSl6RbsCwAHsXyde7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=CplBt4IP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795876654;
	bh=d6HQPdmnENnWvt8ily5Zh9gOoPzKcDgtako4rgi4SFI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=beiYUM51cAYwF1GK8nh0lsTlErFvHnnQJUxgW7Fia8+M0z4OLCawvJqYZxV+JqjwJ
	 P18cQbSlqsxIK6OehOck9L2/xtpXKdlnY3+DAMzuXExSKAFEz1+F7BFMjpAFmPMGzF
	 BvoxiCGwhgzFJITosfzt0JCBoClj3dj58p5btNwShkBxlXnkW9z6ncCwJsVQSmMMs2
	 afeqtA7c+iOheCXyN7xrt/dn7AYf9j5sXfh1Gmio3QkWKlTH2UOFhRnHPVu23e22kU
	 9bvZ3RuYA7jmFrgDS0tHm+vLIA+rsCa+euPcU/BaP+pVgpyoTEbLLrQi1aNM6iQSIE
	 s/yFXKhcHt5iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BAF840684;
	Sat, 28 Nov 2026 14:37:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B390472
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:37:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 19B2840684
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:37:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QNdvehmuGm7b for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 14:37:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D7D74065D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=CplBt4IP
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9D7D74065D
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1795876645;
 bh=HO86CujfgU22HG0DOOO95izlQZfOl/s2EFJbCiuQ/Wk=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=CplBt4IPMXidT6rUdizZDBvJsi0KRIWI6VJLWkBIPVdG49v1o0aqyNmIlLCVMme2F
 7LqJNbOUwZREDNd7R2+DJywhBYYgpko3wzcBIOBfX91Us7NKtdrGT1fq14A/0cYsSI
 McIdZAjXC01COLnPDIJxfaFf4pgu8NHS17wFzkOwYje+BKtFyko9Cxg8ywDO3mvvFw
 kc1MB7J0pKaGV6tYcccrZBpRodLmChmSteNKU4C42sf51+QPMUHUDHogc9VbXKv7sY
 zwRNP4gxsfp5KA1MF4SCHbM66B6nez4lhkqH3fUeQ8KPTZjbdO3cdZ8uF4MArkv4yq
 3567WyKjoM93g==
X-KAS-Sym: v3:f51bdf72230551df:IVRVEGNjUsOXRFauXlN5x7HTTDuu/xCUMzXaOG4iIKEAp
 0Tre4w9njR26K82LkyAFqu2qcImR4xA1EzNjFI/rrB1y3oOfxVogkyYIJq91QaI7Z5exg/VQQy9
 L2QB0Zgq+nQLbUIqt551ir2aJHA4iVZlxgt33GNA5zvCkDcy3tS/BQiCsjEXmglyaweuy8d5PXf
 pcpyzAuIsW7rSvTzTepSf+a//1MgSVHNXqttlpUI29vJXDsX2pfoL0T+IEUyoyXV+z5cng45COR
 JKi5keBvigCn9jYhlSxNjGrvcHl3Wf8QoUqufObhxDbH04EcNTkqN5bQCDnKUU6pNp9ZitoA==:
 qTGssflDqSktgUJ5m1S5vVIRFi3+3GHf2URVMp/7o5yfYyW/KLGOPGArtIWyjiXhS6ymuKYandS
 9pJ64Rtj8XNo2jVz8Lt8V7QddwhmckSbhda4G+MbI9HgQ8btvyfLki1vSHVsWAzLXIMBZZNTesD
 m44ZVmkwnuF9XwGhvcJ7edY9By9xKe2FYc/J1L0xB+3AaRKbToS1F+27AFZ8JpJRke8XcejixBM
 VKku78H0mXWW7wZBgwXciRC1jzPHmsuOwJDor9er480SRHJ6dsNdF8pXt4JQTyN6Hr3XULRiy+U
 tjDkTiS2bWozl5p3x6jea0xrNFAhtvrQLIPQ8uNulmLj9zUywtcDCKRvP7w1gUeTm8uAG+fwoL3
 TD2Mmu3rKJ8JuQYqXM5+BBsmIDo69c3duKfgHmKgeXTn6fM+pSM+1AsBF+bfIOAcM8rZvz29ZNT
 OPN6nAdlooRF7Vp7r7epfUNGGnt7AydDJXhfv59IpNWWYuFKCmGIlwH1T8Vv/d05ZIZOgQ3w/p7
 pBxIB+74kvnmk7CQKI9PCgQ4ZrgS5J/O7LtVCjS9msKH5BUwMtTfF9aemzI+n6n45ZSh5S3Og==
Received: from fli4l.lan.fli4l (p54a1bf23.dip0.t-ipconnect.de [84.161.191.35])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 6DA0BA4C4F3A
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 15:37:25 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39690)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xXJYK-000000005uY-2hrm
 for buildroot@buildroot.org; Sat, 28 Nov 2026 14:37:24 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat, 28 Nov 2026 15:37:24 +0100
Message-ID: <20261128143724.1278360-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128143724.1278360-1-bernd@kuhls.net>
References: <20261128143724.1278360-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH/next 2/2] package/intel-vpl-gpu-rt: bump version
 to 26.4.3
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/intel/vpl-gpu-rt/releases/tag/intel-onevpl-26.4.3

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Series passed Gitlab pipelines:
https://gitlab.com/bkuhls/buildroot/-/commits/6bee71b99a666313153eb133896fb61250380459

 package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash | 2 +-
 package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash
index 8b7f49a611..f3f0e4f6cf 100644
--- a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash
+++ b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  4d114920b71592bd1978d8af32e7acb97f756b93f7466cfae7bb96ceb627ee2b  intel-vpl-gpu-rt-26.4.2.tar.gz
+sha256  7f791492a8ee789240f6ce0021a8c464d348d28437905d8178c50ecc5fb89578  intel-vpl-gpu-rt-26.4.3.tar.gz
 sha256  c31c3cc5fd66d1250dbca1c3d9011a9f874537442ac71c8de80f2f0fed13f297  LICENSE
diff --git a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk
index aaed8a2b47..a0f80941d4 100644
--- a/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk
+++ b/package/intel-vpl-gpu-rt/intel-vpl-gpu-rt.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-INTEL_VPL_GPU_RT_VERSION = 26.4.2
+INTEL_VPL_GPU_RT_VERSION = 26.4.3
 INTEL_VPL_GPU_RT_SITE = $(call github,intel,vpl-gpu-rt,intel-onevpl-$(INTEL_VPL_GPU_RT_VERSION))
 INTEL_VPL_GPU_RT_LICENSE = MIT
 INTEL_VPL_GPU_RT_LICENSE_FILES = LICENSE
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
