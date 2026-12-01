Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C1C606A327
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J5B4QM95;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTLhYxXB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F57A80F67;
	Tue,  1 Dec 2026 00:20:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 64Oc5w57uHFP; Tue,  1 Dec 2026 00:20:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8FD1B80F6A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084440;
	b=eOoLVZ92m5YOOjIhBsDYkH1ApwmlmxcmNi1P86Ngm39UPJ54qlBxzM8ofWZuYHUdKPxK
	 vM2QvQLMtQeCgfLwyEX5pVLTh6iwN77EEsGomhZXBxlajLC4RqlEbTtfD/aGSNdem1UUo
	 DRcTt2uYaQrFt4bO8OT8vuabs5RpsC1vZrZcaOBDjViIECDJSvyz4WVmQEnkB5rrHR+NY
	 0u1RCYU+G9AnQC4ALfz9IaCI4x+6s3TF0EOVAzSg5PKB9+PHOBcwBH/lVygI6EIYW9c1h
	 33djHy+IDnTvgVsAJmj7Y5hOEuFc+yoOAP7JCdR5Cf4P9/FwCa+9i6NFEn3sh3UpGyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CKKzeMe8p/C+R3lqJ+G8iCV2kaFh02Vzxx+/oCCYvMU=;
	b=DG/Ijhn4KKtfmhQFjRAsJg+U6kky7pggAERMbliUJQaGj16g5fDs3KL8stxM/vNyYveR
	 qP1XLyhnB4rk5mch34Mq7sMbymqyg1VTBkEM3dsnTZLkq445R+n97AOk2BYbxUYMEdAtC
	 fXd3jPOr3fajWghIF3Duyop18VYbBDTvytaFodjWadD81jBoC8CTe4EN+2HxB/0SjM9gG
	 CA1FJbb/pYgwzCVG57LGiPKimrb/mckzUkkAedHVUGKBoWuEdy7gQDehvXD00q6v0vpSh
	 JBFX/WDk+ulH1oGU1/Nx+V6Hk7GoIy74SefLgWYFHc2AHUz5cll8JZyqeYkLwCQrHwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084440;
	bh=CKKzeMe8p/C+R3lqJ+G8iCV2kaFh02Vzxx+/oCCYvMU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=J5B4QM95UUvjOnPlwAdJB3wTThlvFDq2OlBQchGuu52magHhAEiKWEuwESvvben1U
	 7Psr5IxkQdSd1y9ew6YIHdBcGErOOtOTTBMMyBLL0ADylxrriLXsrl48LmpKxE2n5C
	 QkmTVxx8dNMxfOUGb9yjt93criT2jFFZs+k2SXqIXH4dVoLzZZT7jN9Uo+Qkk+ZPLy
	 SmS+N0h0dPlULT4iq7uQ8GVovMIelU01fvQCtNiiTyRunu8PXZa7Lfdgx+FosSfBke
	 vUqiohmkjIvULd6cWjwmIYIo5QSOUI8s5V6jPlAC2WI3eqpRm6RJg8gTHKzqp2rxLv
	 gDngalgkA64Iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FD1B80F6A;
	Tue,  1 Dec 2026 00:20:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C2386325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3A184073A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gZavGN0_lOmS for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B4EC240781
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=KTLhYxXB
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B4EC240781
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:37 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71bb0f27587so1231269eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084436; x=1796689236; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=10PN8VF3IQyRnYbMzy8+pt0a9xnXMa8Ckkals9yWm2M=;
 b=KTLhYxXBSFPoPuwFxhs6xrsh/wTPGhSpDOv2S72/4cHBgG10V5TKW/zLQ/bN/lB5x9
 MESWkoGd9oTkfkCLaLgxEymnc/xIVqekwNkejZHHD55He2h2BjQA2ePJ63H9bTj10Bar
 YAC6qaZ1sqXkvNb0EREMLA2QmbfWG+VPQECKXDqX3OgJomPcW5/Qj4gGIL3z7Nz0PP9I
 2vPtNTWgnOBiTChZAgzBI6bRkV+7afYKS71G/ysIvRnujQQjEqK1G6ddV/1PwT/PfXHP
 iGNRFWmEKPaG3KEkaUdjVbL2vUaC7+3tOTkmTFlN02qDnUT36Q8VlNjplTNruKTqFlpH
 1lng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084436; x=1796689236;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=10PN8VF3IQyRnYbMzy8+pt0a9xnXMa8Ckkals9yWm2M=;
 b=gABeNUg2fRT3VmE7WdcOkRzaMChuxrn2BhbTReD2A2608k6xZ3cHnvZCE47I74VHJR
 0jEk3cCy7j9Tlvt6CmKrtSP/41i6DkoFXTBXLrDgtozeql5OjGwNuN5KTcuHDrkaPAia
 lJgC7ZJlR/uO85UlLrqzEGGyclX9rHLXrl38VCJVEOK3bwdJs2CY3j4VuhU5QgDJCli0
 +WLBtpjYUZ7BAvqboAFqb53hRU0DSsOS02CPAlbj10j+O6BfT94WophG7Gg3E7V4mbcV
 9uMfERoenaRfvR8xD4x4Qhi7eU5OGbjUVzzvr0ghnryfiUdqZQlozR4jiGacG9sK80ZL
 aR+A==
X-Gm-Message-State: APuU4Z+Q7enjrSoNbPEYrr+JU4SOCUS95XAf4BeIt902cOxf/OBdYPV6
 DhZgwjQbrXHOxALz7K80YfnFTnaVZCf2yAWFx1HkWpg3OEgJnEOXWEjxPWS+Q4eH
X-Gm-Gg: AZFdTZchQn5kj+oZTCnzxijknUZkvOG5Jae9Ux1JYq1sViujRBMB6J0sDAE5Yri2ARk
 xPHrmiUNrHD4nAujk6O2+2c6RKnR6JL2niusshI9ew3weHZ/PHw9ye6+qXd6ITMgztpmvt2gdLG
 dwTzMZFzAAounl8CnFqJYtaC1cRxSLLd28LVcKReH5k+WFhBoYQdf4r8TZ2bPgTPi2jJVQKM2g1
 YrUPyTvy3ZbgY3XLuN9tTO2kg9FpGclDUOeIwBYTtWST8vjzCShoy9U7e2MwSaHwVxTvKCxBCKz
 RyzOjDeAnKxmwegQ0OOvzjTpnuwW0Uk3SIJ6g72vrF3T7FZ1M2RTEYhDaq2n8LKlgeh5xI406yT
 QRudvgBvpvQiIea333lV6MTDWJ27kkU4yBzekJvkYLMhlYRHTsmDDn9QON43ctNDpJozxesTmNH
 Gmq7D9B60lWJk25hWTh9otEbFSDWTX7Bw7ENKW3exZ+okYNU/DcK1UoUatR9PPgwH7o6BJlapzo
 ip9dhrQ1vzcfnnEChJqkje5NasV9+rlORyT5U8kLPewshEa/7weOFxrPwe1P4QnBmDvnk2ey6Nm
 T7jpGynLvBgJMNh/2HgCKgLOdSBZfwrkmi8lVS4FOFpmQrUWM9hujuCw/Sp221sJvdpKMknQozS
 93t16T9W45nZCsn7O3JiW6lWFQjp7/okDTIfnDqqDVvX1PyZqOUU/pdDePEqQ0X2IKZeC+ELNl3
 usQEJVG2q0ntgerBPGEHjfaiKazf0XqBOkj8EadXPgFdPvoUZtHuif+YPBekftb2r3IjeKi53nB
 FZo
X-Received: by 2002:a05:6820:f035:b0:71b:825e:86e2 with SMTP id
 006d021491bc7-71b825e9149mr16154120eaf.10.1796084436380; 
 Mon, 30 Nov 2026 16:20:36 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:02 -0700
Message-ID: <20261201002025.1461003-6-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-markdown: bump to version 3.11.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-markdown/python-markdown.hash | 4 ++--
 package/python-markdown/python-markdown.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-markdown/python-markdown.hash b/package/python-markdown/python-markdown.hash
index 7ac545718d..1691b08bf7 100644
--- a/package/python-markdown/python-markdown.hash
+++ b/package/python-markdown/python-markdown.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/markdown/json
-md5  e3cc9d462a4eace02b6336dbab97308b  markdown-3.11.3.tar.gz
-sha256  81eb91631dc97ad1efbc76019ef0f80fe90ca49ddf81546752d79989c3bfff3e  markdown-3.11.3.tar.gz
+md5  d413456b9ef1a15a95c1acb626598684  markdown-3.11.4.tar.gz
+sha256  c911a757f33d64a2578bed2d20c57e007b2aedd8a67bceabd593b31143d54ead  markdown-3.11.4.tar.gz
 # Locally computed sha256 checksums
 sha256  7ba4eb6d10b32b2d11dce13821340351cdbbb30ba8ccc67841db2ffd86e79aca  LICENSE.md
diff --git a/package/python-markdown/python-markdown.mk b/package/python-markdown/python-markdown.mk
index 1aecbba812..ec1f6311d2 100644
--- a/package/python-markdown/python-markdown.mk
+++ b/package/python-markdown/python-markdown.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_MARKDOWN_VERSION = 3.11.3
+PYTHON_MARKDOWN_VERSION = 3.11.4
 PYTHON_MARKDOWN_SOURCE = markdown-$(PYTHON_MARKDOWN_VERSION).tar.gz
-PYTHON_MARKDOWN_SITE = https://files.pythonhosted.org/packages/ca/eb/dc0fd6eff604bfb870b7fb68b90985a32caaf3c76f67736bbf7f438acd59
+PYTHON_MARKDOWN_SITE = https://files.pythonhosted.org/packages/1c/ff/8644daa33bfdf552c9cfec8d1fc2c690f57a347808f62c406ac6557329c2
 PYTHON_MARKDOWN_LICENSE = BSD-3-Clause
 PYTHON_MARKDOWN_LICENSE_FILES = LICENSE.md
 PYTHON_MARKDOWN_SETUP_TYPE = setuptools
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
