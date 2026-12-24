Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7DE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jr3GF07K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GEv2Y0jT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9616480A76;
	Thu, 24 Dec 2026 18:02:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aVwJoPpKkPGx; Thu, 24 Dec 2026 18:02:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B1E2E80EC7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135322;
	b=QehsH1nrkDQ6bN6m3dMwEffs9Ny13Pc56fTmMSb1WReo8mtUzbeGQQu50qtGnsVlDqcE
	 /wrWsB1J2yh3NAzeTQ9KB4b8gdYMt5L45/pxyk6bI003e+acg92KGcB9zPXHRLJnJxZzN
	 Vu9Bcvj2JgurwEpCUg+f2nzwneXEgwxtri3CguIg/CyONKaRd1lQbfXegHnZAzeqcd0Kw
	 URvB7oKqOdu7eoFo3Otjg3qaD0QAJHux61+nEqxkqJs7lgv8pQm0fd/N42rKHqvOTUfcV
	 lmUMPj9Fz7mi0nAFSSIpdN9pivn1bycBep7ilt/W/18xTO65T8MNl/v8m0/mbnjh8MA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lEwZMjm8ve4Dmcduwb5DEZfjZaR896u4/L2KT+dkstM=;
	b=n8dgDMn8av0CHeXAQP2/gjoCcSDM8Mzx6VAV22uGhrnJWSYFG1p/iiUpt87jkm6IHJ4p
	 BTnOwHeW6UQs+0flTmHQoZYvNbfePRQg5DGA5qXczbRMpqSTrszHyTflt9wFkJJPkbJCf
	 5N9u6BhwZoQxCWkJa3/41f951sHAXveZakiKM5PSME87VjV7nYU/ATZNC/0AKxnkXZ9D+
	 rGfNQokZmjKNmzrRyNmELCUy53zrGyghHKY3gXM0DiKLaEB1mRiBVUigHUInxEWVkeuFP
	 CkDJ/+4jf7MCbVvPigqA+aKboOvGG8949OVuCyRubohQndELZwM8O+g2NY0e/MSOSKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GEv2Y0jT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135322;
	bh=lEwZMjm8ve4Dmcduwb5DEZfjZaR896u4/L2KT+dkstM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jr3GF07KZW2HQ0JuGfmsrHzqhoOcZImRFuRh7OEhL24PI1/U5zEG1H3dYNSGgs4HO
	 AMWO79P15387BoUhrUh3/2NjbWIbKpOuhXKVboKvv9pNkByvvFi7Rg3OIPu+XeUvQC
	 4QpS5pouNMsk58hlZchT7SEgR/wRRcbywRxCmUDb46DIA2v070A/nKTaBZo1kSqBtN
	 IxGlk8y0YP/GvxxhECwv1hWNRyo5j6Rjk2PtZ7yiff2EawkIUUGdzUb5c9K1Y9jdCo
	 z0eT1pE2aHtlew8XgjQotQYDeFsiJ0f6/dU1JfDk5cTQzATb+QvntUrUIFR3VyDnz0
	 VAvl3r9dAqiCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B1E2E80EC7;
	Thu, 24 Dec 2026 18:02:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0701ABEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E15C080EDC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2rsXH3Q_BroI for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5852F80EBE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GEv2Y0jT
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5852F80EBE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8SxRf5bFTWRgn8SxBSXd; Thu, 24 Dec 2026 19:01:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135313; bh=zER8f0Jpa5CwN4DscXr5eLYG/i9KC6ufyD1rvg4sTfw=;
 h=From:To:Subject:Date:MIME-Version;
 b=GEv2Y0jTwLEjLVVGmregZrUZ15hy69dZi5Tl7zxoKo5wlFU9n5IMr++hH2YwAiSQ+
 50vZs0+gdKs7LnbJwokNZH5EAUT/qeagyZ8aMs/KX8bKFlV/omzHnYHyFNWa61FiGa
 L8VKYVMun7+pJdcGKbQDC/0RZPw9OXRVsMSRbI2EftQO70VHUdrxQ647mVo+yhjEJs
 T9J293LmoydImV+WrkqAGIai7R0sjM5IR+Nv8ARaI6uAQxS3WckIOCfSP935ytrY3i
 +9g6ziKk7u3nf+ov2rB0wAaafDIsfl//GfDgRDQTedbCsuOSoGfw4iRo9geY6jGvUK
 b9fOZ5PXRomeg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Gilles Talis <gilles.talis@gmail.com>
Date: Thu, 24 Dec 2026 19:00:56 +0100
Message-ID: <9077af41112870ac1b1c774cc15f11fa9fe1fc6c.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBk4N4jrqZj1lbEcJpNL0R9B0Mr767VyGKIFRn5Cl+6e59LgdUB13sBPBDi9sZiIqYAEqGFjKZopE0pkBXG31+/yjVtRlm2EeAb5KWyrxhYQWt73brzL
 IASrMt4/ZfQ/EChRAwheOZV150+qDGFuYL/yRTA6ctnYx2FOj3jffFJ0g4hgBZrBC7zvgi8UwU4pSyTrIWt6OyrtsOwghWEfyq/RBIljxwSB8kTpmWNYCff3
 olt+v5bs+rJ3uSU1Mk0d5t8Ht6OlHrC4lWcuKZB0Vg4=
Subject: [Buildroot] [PATCH 08/11] package/tesseract-ocr: disable NEON with
 software floating point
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A NEON-capable CPU can still be used with -mfloat-abi=soft. In this case
the compiler does not define __ARM_NEON, so the NEON implementations are
omitted. Do not force a successful NEON check or the linker will fail to
resolve DotProductNEON and intSimdMatrixNEON.

Fixes:
https://autobuild.buildroot.org/results/43589a07d0317c2251511746e2afbbf1315c3481

Fixes: 789e84b5dacb ("package/tesseract-ocr: override neon check")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/tesseract-ocr/tesseract-ocr.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/tesseract-ocr/tesseract-ocr.mk b/package/tesseract-ocr/tesseract-ocr.mk
index 4f5be993dc..4b69a5b4f2 100644
--- a/package/tesseract-ocr/tesseract-ocr.mk
+++ b/package/tesseract-ocr/tesseract-ocr.mk
@@ -24,7 +24,7 @@ TESSERACT_OCR_CONF_ENV = \
 TESSERACT_OCR_CONF_OPTS = \
 	--disable-opencl
 
-ifeq ($(BR2_ARM_CPU_HAS_NEON),y)
+ifeq ($(BR2_ARM_CPU_HAS_NEON):$(BR2_ARM_SOFT_FLOAT),y:)
 TESSERACT_OCR_CONF_ENV += ax_cv_check_cxxflags__mfpu_neon=yes
 else
 TESSERACT_OCR_CONF_ENV += ax_cv_check_cxxflags__mfpu_neon=no
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
