Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99810606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xba5OlwN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=cW21yGeO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64F5181E47;
	Tue,  1 Dec 2026 18:29:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 702-WE5ZaOmq; Tue,  1 Dec 2026 18:29:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DD1F8111D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149767;
	b=cfom7w/WR/6vv+Izhj3spUUY8k6OcDoaMfG+ekVFGRa3B8dpG195zd+1eTBSmN263UJs
	 odwGaKBud9o8tTf3CrnA39Snr9PZPBtT/wRz4lZS5HYnaLTUcUAk2sBVncR1agxWfeKbM
	 z/guPPOex20VMpLAIbmfDkvvhbZORfmNZT/8OoqXECwUZN+j467g29QNGMJY/SaQ722aL
	 A2bzqjoyYzJkCcfcdYscEWnbPVwV/sT7cWHrbdX+Uo7+dEgqUg3B/KqLZxVTPFKZDvtXM
	 whiG2lOO4RBv/oRN8+43X+F+dbt975NZe95b/fCeKujLseNMLYZWu80962AXM2ofVwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149767;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=67egVnfFAP9WdgP9pnRLvc0nF8lUC1bFY0uRi7vrKSc=;
	b=sdtcluuOOGxpp/KV+qVjOhGJr6nTcrsSVQhjqwcsmjxP1C4215aNbDN1XYqb8F7OWWh7
	 0wOw2wIxbTfawl+5h4VlnuRQATZDvp0GxsUd8SiKEn6RpMbEpG/qEY6y2Fr8P0ge23eHi
	 3enZspnltoKLH9BLZ+EX7jG++yufTdEhFbsPcB2uSB051sCP3JJ3NsD8S0813irdWdt/Y
	 1rNbMpzuXiJyJ4RLVeRHCpz73Uvew3ZfzTLudYvcJ6UUBqw7jWlEKw/h20C0fDRJ7hAaT
	 Ml8kmxt7gxRa9ynoRBFj6DzbTcjo3SMCtDKtcaZ8Jln7IyQqTDQnAYSLs4sNP4h5/nA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796149767;
	bh=67egVnfFAP9WdgP9pnRLvc0nF8lUC1bFY0uRi7vrKSc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Xba5OlwNh22fVdsBWZht6Iq/N6qOjlXw+0Ho1oNK3hSxj3n7zwJWPtAISwwOkFza3
	 GFgpwW+CF/RqsL90E1t3E20agLLIMGk9Jhj3EG2DRQ0yztRaFL8MJAs5sIJMyHzAFh
	 GojxpYVe4KHPzTp+KlIyhMjWTviYOqdcSLNnRyDIU9z4A7tTGchRPn8VAbE1zNYHH5
	 E0wo/JUMHS254ZC23zTVmdMrSpkZll2mcQPypSa5E9B2NSDapPxu+3HvkNvSZuO3VQ
	 x3sT5rdXQ4REgeC0Ce3geWJ31soYr4rit7RjeUsJ0556njOWqeJZsGK+iDM86heIse
	 pEcRdxF7rwi6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DD1F8111D;
	Tue,  1 Dec 2026 18:29:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FDA6472
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:29:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8F25C4038E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:29:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yQm0zNBumSsm for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:29:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 990024016B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=cW21yGeO
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 990024016B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796149762;
 bh=muGKEUy8WJQLgUYvYB7oL/yzcRRMr7Z0tunqz2UUb0o=;
 h=From:To:Cc:Subject:Date:From;
 b=cW21yGeOmkSeqFyByjBEIkuSas/FozO60JTDZIzg/hpes9InXZ4b/0kRem/kMcwpf
 BBKeJvJ6936vPj2+KPhaH4rcp9Jxm2+W7PogPqKwtAkToFyx4mBNT/IIVTxwI2OAnb
 qBN2Oa2xIGITwOK6TiHjyKzKKnlYii61Mnc4rW76a5Qlf6zItbW6HU1LiCak8McE2f
 jEyMOaprwygcNChmPXxYVbthxU1twivygPCSxO2Czow0iKb4n/IDF38OvaJyj04uEw
 mKk621JbYgBDaGBVC2ME6zjaz4B+1/jNZEjifRLhVdy2V+iXsDg0Keuzel+Roy/w/Y
 BrlUYvBT+9WIA==
X-KAS-Sym: v3:f51bdf72230551df:WfUsPrVOjUbX899a+PnDFs/K/iyNIqQbaf66wfHdye70c
 uDN5huU7M1S6rzLtiAdqshiVJJ68p3xWSMNi6NhJ9eUHyI/xVidJKZk2VuztSf+icJdyz11CQ1v
 JWhRhTf3ZvU1qMk5tSkNqPwJOWsPH7Qo5iWBafjdKNdNBOUBL+VVET2eKI5Mq1Fg7OI3FusWC5F
 norNdGq2rMiLUNZCJbXvstP4vKhPhp3Aw6qdVYcOgNvlGPFmXolki0/ohNF7NUi+Ah74erFZ2+p
 KIhgo+ZPkAxY/Yxjvn8Ai/4kzxKQdQ78RsPrNZhGV0IWCE0RAQ846ZBrfyuhycTotD2js6Lw==:
 uuzRPiViKtUlMMEOzD00fsiLCDTAcbxGX4aHxQ86BlVxLe8GDI+eVtYcCImpy9qCFD+PYwbwOhv
 Yf24g+9Bav4ccY+kjiuWiK1G8FCcXrmCCvs9Rm28tb129sHdu39cAeEaCFixPXqFaL+TOzXUMzN
 CXTxhKTCSdvIW+pvzJty/vnl+S+IaQfFM9d2xwj1HGh69mYVDIsXv0mPPURt26ePRDDw5gl8XVp
 VzIsmKbyRtyQnPKcqW9gHTRl9O3YZOA8/+Qwp1ntmgT5GHbIJjoBYK4fJrRahxaRG7tmE3LCF4W
 QAYn3GSvTbStgzy5lkKHW9KlBXMKurArh2ZmmtNYjn5i5wAVQGLcTuzOcrrETIO8Mj6A80U+wvF
 bmpyh2NqUkMsB++tmC+4m3IKpx8IF50Zn5p7G8IenXR01gpew6X8B1GHFLYYMyzlot0PMOwM4p0
 1QklmWyL3OSle7Y0/Hkhm6+myf3/z1wpsgEzn2G+O+hpE7Ok8duBptElbespyPF9Fhf0PzsiyBl
 TNEUeZh9DvovUXoPzafynVJqE2PLt4AH7Gyh7XSlquiZ+frMqNqcP2niKrIA9xR20XEeoY6EjeI
 QavuTUsTzj0GSy44i3Iz+6Ixqaco5xv0SMLVUqbfFNrjXw==
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 2C356A4C5867;
 Tue,  1 Dec 2026 19:29:22 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55248)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xYSbR-000000006eh-3fEa;
 Tue, 01 Dec 2026 18:29:21 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>
Date: Tue,  1 Dec 2026 19:29:21 +0100
Message-ID: <20261201182921.754592-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/libopenssl: security bump version
 to 3.5.10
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/openssl/openssl/releases/tag/openssl-3.5.10

This release incorporates the following bug fixes and mitigations:

Fixed out-of-bounds read in TLS 1.3 key-share processing with Suite B flag.
(CVE-2026-35190)

Fixed unbounded out-of-order fragment reassembly in QUIC streams.
(CVE-2026-84785)

Fixed possible NULL dereference in non-SMTP DANE clients.
(CVE-2026-84786)

Fixed use of uninitialized stack data in QUIC automated peer detection.
(CVE-2026-88822)

Fixed AES-GCM-SIV AAD forgery after a zero-length incremental AAD update.
(CVE-2026-88823)

Fixed use-after-free on retransmitted QUIC CRYPTO frames.
(CVE-2026-95691)

Fixed out-of-bounds read and incorrect IV length handling in AES-GCM-SIV.
(CVE-2026-95692)

Fixed use-after-free in PEM_X509_INFO_read_bio_ex() on stack append
failure.
(CVE-2026-107493)

Fixed unbounded QUIC RETIRE_CONNECTION_ID frame sending queue.
(CVE-2026-107494)

Fixed infinite loop in CMS_encrypt() with an EC group order of 1.
(CVE-2026-107496)

Fixed AES-SIV silently ignoring Additional Authenticated Data supplied
after plaintext.
(CVE-2026-120666)

Fixed relative CRL distribution point names rebuilt per CRL in X.509
verification.
(CVE-2026-121482)

Fixed unbounded memory retention in QUIC server for rejected streams.
(CVE-2026-124709)

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/87e43aaab29a8bdfe5cf889efb96771a5594c589

 package/libopenssl/libopenssl.hash | 4 ++--
 package/libopenssl/libopenssl.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libopenssl/libopenssl.hash b/package/libopenssl/libopenssl.hash
index 3938a81e5e..e9303cb085 100644
--- a/package/libopenssl/libopenssl.hash
+++ b/package/libopenssl/libopenssl.hash
@@ -1,5 +1,5 @@
-# From https://github.com/openssl/openssl/releases/download/openssl-3.5.9/openssl-3.5.9.tar.gz.sha256
-sha256  603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a  openssl-3.5.9.tar.gz
+# From https://github.com/openssl/openssl/releases/download/openssl-3.5.10/openssl-3.5.10.tar.gz.sha256
+sha256  809c73022dfbda5dc7c6c6908cb838d59cbbace61c02f4e6b5cbf0b3c456ca03  openssl-3.5.10.tar.gz
 
 # License files
 sha256  7d5450cb2d142651b8afa315b5f238efc805dad827d91ba367d8516bc9d49e7a  LICENSE.txt
diff --git a/package/libopenssl/libopenssl.mk b/package/libopenssl/libopenssl.mk
index d6c9a463ea..aab95d289f 100644
--- a/package/libopenssl/libopenssl.mk
+++ b/package/libopenssl/libopenssl.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBOPENSSL_VERSION = 3.5.9
+LIBOPENSSL_VERSION = 3.5.10
 LIBOPENSSL_SITE = https://github.com/openssl/openssl/releases/download/openssl-$(LIBOPENSSL_VERSION)
 LIBOPENSSL_SOURCE = openssl-$(LIBOPENSSL_VERSION).tar.gz
 LIBOPENSSL_LICENSE = Apache-2.0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
