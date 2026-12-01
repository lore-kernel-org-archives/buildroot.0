Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F05606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Lk10ZyYJ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=hHmVuTVr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C29581103;
	Tue,  1 Dec 2026 18:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eYFK2g67RdF1; Tue,  1 Dec 2026 18:21:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B8EC6810EC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149276;
	b=M6iCwYr1W/g0KXdGh1LE3Y2yw/sXlLzDRY3yWizR9AbGQlDrFHgIrYiA4aUTqT2XHVrn
	 9nfXSMZPHGK+Nqd8iWIWWUDimAgrqsa25Sv8HCqod4arcQTfUuE9og1qncvTcFCQatmnC
	 465vntpRkq0MKntLqgOKaTsqhB+cVJn35Vat83XjKXLCwMnY4utxbnwushuemo3s7lKXt
	 /J/mHlgZl39TroLcD2Opcb5Ryxozo/34ZH8WCeeD4jPWqSHxB9egTyKPl8Y+QC/qGOjg3
	 y1Qcjq1rVNPfu8Sp+1CKrOqMBH1MRgQs68D38wFrLKg1K/xitO4N2pqgL2OOPrdSy2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lUltyjY60VUQxs52IO5F7e2IjAcnx2bC79tputjxAAQ=;
	b=dgcea/enCX4VwGfakFAWqm1AV/rC4VpPe41kP+4X6y/XeMUqImLdX6ezTj14p8oUtBVT
	 X7jV2rXPXP86OkRySm7mXvuKUxKYOzXeowTaNwiCKkgNLTOXPxIjxQLNT+oOr+eYQkA8Z
	 IXCtZKJp7EXoWJasud+DeXJsEclklX6LF8aAaifNo1pVLJ/hct48BNWgiz6Kv2zlcm2n3
	 S9SrUedOR7ix68cXIVjHhSkYLi/2/ABEJG9Y5Hv5x9/2P8W8VPPEaVCdHc7inj2l7HtGL
	 SzJDF2APCUucbvnXeVjBTnO7JrJUWJq/CkklqItVonee/8WIlDaKF2arytHd3AacvZQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796149276;
	bh=lUltyjY60VUQxs52IO5F7e2IjAcnx2bC79tputjxAAQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lk10ZyYJ6QqkkqTILSQN1NVKNJyRkr08fXKx6HYve1gIVnkYdMUdgO5dGAG9Vzj5A
	 R9zLA5xV88z0CvcSnmaHiTW3AZiDxGP729Y0Bwj7+of09IllzeVHpZSLStrlp7D5x2
	 04uSpNegXLiqCoxt5YvDomE5z4w+leN5c0EnlsXCR25Zt7AfX871ruuYXCF5CpKChB
	 1jospg01ZrHGgG0QABSonohUDTiYeta8hNE2B3zJ8HVH+cOllX+SRxxfnLLWLr15jc
	 NEG4DZU7bZjF5vR29IIxV0QXoBqlSFHNWLzo4PfYYnYn902gpyssOoDBPNBOzbv3ZO
	 4IkcZXE4XXCQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8EC6810EC;
	Tue,  1 Dec 2026 18:21:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F4C04E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 84D3F4016B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bqDLRln5KZSn for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:21:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BCBBC4038B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=hHmVuTVr
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BCBBC4038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796149269;
 bh=+NZURbQ2yQBpvNUZx8v+L1DZoBUE6PYMKuAoFkHfnvo=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=hHmVuTVrkzwD8Nj+vF1e4/KNDos4n2/j9NElHV3GDh68snPZeeLncYU226w55s/RX
 OCdoP4oLAG98LBAh8VSyN9/eHgJU2cXo8pHs2M4Th2lvyw8TzzTGG6gmWHfg91O9Sd
 DnpvaOaUAGAyQeWwdnC/D0V4f1uV7cTutgCeNZ8DBa6YH66P16wGR2yRnkn2uv9Y91
 J5vguZwqzB+wc+CY3/q3nmtwBw6NxzaW72nvcWFruoSlR9NOXhOGg5j5h/VlZkamDU
 2w/v93zwoFh9hTiaxL2yldrkknEDR75TVGnYVI+azcBjFpSVnQpVLT96mUqpSWzHHB
 Yglm5AU4vjV4A==
X-KAS-Sym: v3:f51bdf72230551df:WfUsPrVOjUbX899a+PnDFs/K/iyNIqQbaf66wfHdye70c
 uDN5huU7M1S6rzLtiAdqshiVJJ68p3xWSMNi6NhJ9eUHyI/xVidJKZk2VuztSf+icJdyz11CQ1v
 JWhRhTf3ZvU1qMk5tSkNqPwJOWsPH7Qo5iWBafjdKNdNBOUBL+VVET2eKI5Mq1Fg7OI3FusWC5F
 norNdGq2rMiLUNZCJbXvstP4vKhPhp3Aw6qdVYcOgNvlGPFmXolki0/ohNF7NUi+Ah74erFZ2+p
 KIhgo+ZPkAxY/Yxjvn8Ai/4kzxKQdQ78RsPrNZhGV0IWCE0RAQ846ZBrfyuhycTotD2js6Lw==:
 AeS3l/oIQWT8Kvw7eg6BUita/QQuw0tWEoYBxmjf22tmUS3T0Hv8rATPpWRcl2C1hlrncWJmNlB
 t4D8xZhtexKlPki9GuhB94tFBHtjO43RUpIqBk3F7Y0sRIfKk1JeP9baq7Y96t1xkr4FExf3Rms
 Vhvyc/C7Njp1ED0ra2yLw+2gJ1n5o51RILBuY0e4a2nxiUz1nekirJZ0onnr3rfKGEIJfwEPgSp
 GhFyct/sKfpnwX8Q6//cv+UwGeGhnRKYc0AcH0hme4GU+5YKMFdZEzbtpI9ZcW+fcXtvHueJDPf
 kpx7se3TSftIe1TFBNl1BBjm9qEtKAnENNEbK+zxF7a9zIf0JIyYhq0PP0LdVF1tKKPdoGI6RNC
 OI7OoSaC6jA3okSve8OIOTbq7OBnEtxyUwz/PkLjOwpMEpr38URHQXe8FNKS+637mbwyVdFejH6
 I3JBZOxtvV8pBteyd0pMk1yxQKZh6nBsbv63jMKZcqYlgiaWn+ceNst2YiKH+GF7/xaFw20nkTZ
 pWo6TJtIHo9b3Bw26mQEDj1gmEspT6wb4Jd7jw9gvyPTrT7g/MoO8fPb+5sdWB6L+i9rdDS+Idr
 aek=
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id C37B5A4C591B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 19:21:08 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:41326)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xYSTU-0000000059Z-1EYI
 for buildroot@buildroot.org; Tue, 01 Dec 2026 18:21:08 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 19:21:07 +0100
Message-ID: <20261201182108.76365-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201182108.76365-1-bernd@kuhls.net>
References: <20261201182108.76365-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 2/3] package/kodi-pvr-waipu: bump version to
 22.10.5-Piers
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-waipu/kodi-pvr-waipu.hash | 2 +-
 package/kodi-pvr-waipu/kodi-pvr-waipu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-waipu/kodi-pvr-waipu.hash b/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
index 68efb3a6e8..d0f7c79110 100644
--- a/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
+++ b/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  0ed514daf78e805c02517f3c9a7c732d235ab7b0f9897e82d68b384cba724154  kodi-pvr-waipu-22.10.4-Piers.tar.gz
+sha256  569b2d77603427ea1d24c2f7689be0e33ddfb908ced7369b420fdea2c8213c59  kodi-pvr-waipu-22.10.5-Piers.tar.gz
 sha256  4202d4fb329f58c83ba921b56d7071e37f7df3f15b3820a3a04ef8eee49f54d2  pvr.waipu/LICENSE.txt
diff --git a/package/kodi-pvr-waipu/kodi-pvr-waipu.mk b/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
index 9ed62e0da2..84ca4e0fa9 100644
--- a/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
+++ b/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_WAIPU_VERSION = 22.10.4-Piers
+KODI_PVR_WAIPU_VERSION = 22.10.5-Piers
 KODI_PVR_WAIPU_SITE = $(call github,flubshi,pvr.waipu,$(KODI_PVR_WAIPU_VERSION))
 KODI_PVR_WAIPU_LICENSE = GPL-2.0+
 KODI_PVR_WAIPU_LICENSE_FILES = pvr.waipu/LICENSE.txt
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
