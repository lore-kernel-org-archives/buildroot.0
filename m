Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F132606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SLvUKDoa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZ+BNdaf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4992080FF7;
	Tue,  1 Dec 2026 02:01:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nsa9srXGymhw; Tue,  1 Dec 2026 02:01:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A05780FA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090510;
	b=DUipdQ2R1LGp1aDeAeVpmG/ftoF51zPrb7rTi35d8dBVRN7acnOb7B8UDcueIIr8Sh+K
	 lVAL3WlBTv9zJDwzU1tU9VBpy5MmxuiuPdmI6vG4SheRDMmMiojYbIR+0OSYiP0j+ROmK
	 S+H7qDj/bKGcdn0btgYgd0GYowHnxuUy5IZoWiArpOWGWj8xCKdkad7Yz6E9NlVul/cIi
	 YTiycPZawK7gDiIdTm67q9uoHVG8tpmBgcGrAnU0kZcHt8tpRhrgPqlhHBEGLX3PKVSCW
	 +94lzaDmbTBEcrxWGe9CLbjYTe301XOALG5v3t+qMO1evia4kXS1SKEcKNgiL2/Wc0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090510;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hAR2pkPaXoHTbyGhuJohyoDc44eDKVB0KOxQX+tzn1M=;
	b=bQsbPQMV9kMERlXLrdiL0sXMf9yfwQ8pP3cZt34o59sPQylD2l5xCqezRdw5HnsMHEEC
	 Ch3OJrdQuYtICh4JXdpOnaFJMzBzfm6f8qugkxkuLqpOfWIHQ1FMH0jLTqArpH1mu7/27
	 t+WZO4kQC3RiSRAbjETWFCIH3RQtmW8znQ6cvO8nsh+EfTFrAL7GI5LR+TfNLLcHhcElh
	 Le49XmZ5Sk0q1/aBWhQF661e3oTm7l+vzKzqJ381hNfWcDtH51tjNxh83ZqKTBA8Be6hX
	 PTe7G23Ll4n2yieF0+B1WzGpAx5lxVLJphYtr7zD11CU96/VkN0XtEE0rVu7zk/+tTA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090510;
	bh=hAR2pkPaXoHTbyGhuJohyoDc44eDKVB0KOxQX+tzn1M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=SLvUKDoaIQjd06r81utyj5JgJ5NPWfrWhrxnXkeOFugBNsXd0SxPRdne08+HO12IS
	 bSjFRKI2RfjvMeHpmkzxk8xCaYkdfi7ieFk3Si6nqre5xJQdDRb67y0gd/Z9S0kfqL
	 URy1w2kHE7ZIdkiNj1RtEvbilWfFsrKH/B11LQr9Ag+4d5ORuMy1E7JO5nVofRqc4h
	 I1GE6aKLfTtILJwoDFWD1crKEw7kNcMdJXanORTPJkkI9twtZxK3t3lqHs7RDZjlu0
	 iNeoiGDyJnxUnUashtdQfxLTgv04kEBFOkcmPnB83yxqh7kbsizcFUc/mkExHK+OHm
	 19lPuic+UR/lQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A05780FA4;
	Tue,  1 Dec 2026 02:01:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B7B8D325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9E4DA40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZLqVcHUFc1Cy for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B2FB440024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xZ+BNdaf
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B2FB440024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:45 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4adea5b7a2fso4173118fac.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090504; x=1796695304; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=p9UrIrvfM7QXtZHVfQpE2lDxQsA7kHB6FlcyIwNB3po=;
 b=xZ+BNdaf12szBpt9snY01zDX4g1OWEwotcl4SulXp5nEDm4y3wFbcpJJrciwSgn0J3
 perIc3ArgGEe9KA7oDATkaTIYtp5xqrn4hNkqjz8qQTIAsicyvksK0w3VSjXNMpIMVit
 Ba5x751GetNqoogYaTNpsNKsAegdOs9I9elORWW8KcpNHHTKD/XcOyTLTNEYXiORuQA6
 8sicw6OMsh3MbIxC5HCQdOTZgghAsh87bEAMtBTCkCs4+WjwSj/uCa0GneFiBIZHcp85
 2MmfzGmSeAOGtAlA61JL8VtrkO5skenbvhMJXgiytI9yaP4syICuXd9MSZoHgUNCHHrP
 FNnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090504; x=1796695304;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p9UrIrvfM7QXtZHVfQpE2lDxQsA7kHB6FlcyIwNB3po=;
 b=ziF7BHaEGf7PUfdImbM0oTxQ0ilGoqltYH1k6X91cTd9VBpO55iQsFcW99NUruyVkz
 Sjx92WXFLY9MWW8cf04+c/RJ+Ynzza+wFFqGuXAPkUnR+NIzJJHK1g0kUrVhSx2ZR9FS
 2w75Powy6CkhjnZ2Ys19y+ihk5DcV5LP84KetA8bxDKC0q0yVzP3idDwbbSq2spde1J9
 kKnowga+TyrK+4XwyRdPSwUTkVPFX+iL23vB4YEd4r7Pl5hE7QLnOrxWo7wbLVlCVHJu
 RlggAWG1mcf8Tr1IYvZUZoISTYpzAwra2ZPUGa65Xam/c5CB/Kq08I0iKDmcjhyTLaHE
 tVog==
X-Gm-Message-State: APuU4Z/+5VWGsIyAvgOFheoRmotKySM5Dw/APCEG/QtQkDH8M8lkOwCK
 6/qV6MZlXVhGR95y6dT7PGO7SdfMXEx0pIsEz2AUonHUSyL+ErTueiVlaQ4MJ1La
X-Gm-Gg: AZFdTZepLM4IqSKQ6GQZzLS8zL9/ol+4pYMmnKPu+j7gG1kB2EA0B7mO95/X2ADxOKQ
 sGvGC6/kc9NFv5mEvxyj0+/2Nr22MLg45M/EGq/jTg/Y8gS41p804hZZvxa0KCLBDiroeGOxGzD
 Ss37Dr0/AmGeQn8DmAKAxwjrO2bsC9A5lESorYP6+pXQvZu5XtMY1YYZCkUZcgSzR14jL1vV4Rt
 mqY0vnXJxmH8Z3gbvI4GcfZV1UZb+EhfQ5ainRMKHg9bYW6O22+BCGRtItUwNIdlbe9iPaB8lz7
 Ur4zKdyuAwarFESVwoNUbj2wOifJcg0iz2oVnvrNUeVRxzatrSlzeb+k0KZ5r1HM1DXwaaSaHSY
 qmqtqW2haCogYFrJsnRDTtfTeb3C+Etu8ErnnPX0FF2RXfxRwz5ywwytu5IQMjHblvT4Lfd5D8Y
 ZTJo1T/QcEHgEHmmSWmrHhrS9pQOklT35Kehcsw9QczVlgLLdvVEcLNu/O6i30jc2AWGH93woAv
 Al9NpRErbYAmkOKRGgr63oQh9ObXmzpHRI0zoXm4Hhye2e+aoACcn1tM4i/qUwp10wi/gTtZksq
 4eQdoqWDQ0DoUCP2Y6ow5dwvWznviExhMU8cva8mR3AK2QK73h78h95qDMYfiOZuE5+6bPucsT4
 TJmorjijOIC5Bs7IzMV1ftFRa9mlEk5rZRxIVfACD507Tv0GeKu/ESl7kCwrGsSczHsPEsfeyUX
 qa/+bT0NXNxmqZr6OUcWtu70zqj7pF7zsEF5xDBzhdbMCGLJ5NGMHIamaaS/o9w+4AIm3UB2FBx
 5qs
X-Received: by 2002:a05:6870:4796:b0:48f:e137:d92f with SMTP id
 586e51a60fabf-4bc872d60b7mr31886703fac.58.1796090504440; 
 Mon, 30 Nov 2026 18:01:44 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:42 -0700
Message-ID: <20261201020116.1873731-17-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-email-validator: bump to version
 2.4.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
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
 package/python-email-validator/python-email-validator.hash | 4 ++--
 package/python-email-validator/python-email-validator.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-email-validator/python-email-validator.hash b/package/python-email-validator/python-email-validator.hash
index 16fb9518f9..4c2a6cae1d 100644
--- a/package/python-email-validator/python-email-validator.hash
+++ b/package/python-email-validator/python-email-validator.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/email-validator/json
-md5  379aa34f196a66e16c5c0dd0c2abb2da  email_validator-2.3.0.tar.gz
-sha256  9fc05c37f2f6cf439ff414f8fc46d917929974a82244c20eb10231ba60c54426  email_validator-2.3.0.tar.gz
+md5  abb1c14c120db5018eb88ad858b729bd  email_validator-2.4.0.tar.gz
+sha256  be487bc50bc3bd832a98515a55a15649d9bec06d954fa178663190714b6c4ee1  email_validator-2.4.0.tar.gz
 # Locally computed sha256 checksums
 sha256  672179752e109134a3fb2bdd0780b29fdb7a03974f0f586a13aead5129562d4c  LICENSE
diff --git a/package/python-email-validator/python-email-validator.mk b/package/python-email-validator/python-email-validator.mk
index e54387869b..14b4a7257e 100644
--- a/package/python-email-validator/python-email-validator.mk
+++ b/package/python-email-validator/python-email-validator.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_EMAIL_VALIDATOR_VERSION = 2.3.0
+PYTHON_EMAIL_VALIDATOR_VERSION = 2.4.0
 PYTHON_EMAIL_VALIDATOR_SOURCE = email_validator-$(PYTHON_EMAIL_VALIDATOR_VERSION).tar.gz
-PYTHON_EMAIL_VALIDATOR_SITE = https://files.pythonhosted.org/packages/f5/22/900cb125c76b7aaa450ce02fd727f452243f2e91a61af068b40adba60ea9
+PYTHON_EMAIL_VALIDATOR_SITE = https://files.pythonhosted.org/packages/c0/4d/f5e9d9de19f4b8f9e33d802fe3efb0ef96e88d4d6d45d604f335bef2f1ef
 PYTHON_EMAIL_VALIDATOR_SETUP_TYPE = setuptools
 PYTHON_EMAIL_VALIDATOR_LICENSE = Unlicense
 PYTHON_EMAIL_VALIDATOR_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
