Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E08606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HBhBIlpn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgdOclz1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A485C8108F;
	Tue,  1 Dec 2026 02:02:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eET8lev3pIs8; Tue,  1 Dec 2026 02:02:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B9FBB80FC6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090553;
	b=DpP0u68ZsMmbRYAFXEsM2MUefGy1XVIY1dFK35jy4I12kAlnLvq2EzzWMDwzwe/rYGUa
	 hICTh7agoWBwuMlajFqgunbjkltNLpQKv//cxYrQmXoGVR57v+JGt2RBhmT7tHgs9wMHw
	 VO6sl7tigKfK6vqZ2HbD2xUYISAlLr3M3FP6TJUzRFP4b6dMJQPa2BJGh8l5r2iec32Tl
	 0HLK+oBt6mtEwU4FMyB8O0CLRpO6QNzfVsii9HrqX2RCWmHAkkUcYIcuKgdLSducTd4RX
	 EblZ3Xt0lciYa1mavJkzoQGfxgiZAXZrp0hae7osk/oIG89JXd5E9vvi9m9xCpxgdWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090553;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vo8cIroXfnEoeG89vn8T1Lu1D/iGBXVmRgL9pwAie7k=;
	b=a2akZDeNyjsRCBoFtAsM4xQ1/3IakwMJZyZ+AID9B/bG33kDJMI8FDMlOEHaTmGusG+i
	 ddf34nGdZVkom2m7ywY+2eSjxEoVa/Sj8FdFcgHuTwv18C1WRx5SSrt5Lw7lfnF5pTKbc
	 +c63a2rkgTP4iSbSrDg+a8jkONxlbauvs0jeDLSPkmTEbr8NGEyuI6x9XS+XkWnOEL/q3
	 dJsf2Ap95T8bYBTonz6Og0hOIFNL1XO03Ut5ceuncSQHtAC+F32EGnS6ll+caN8DR9VoR
	 /AV6rQbqmy1vpu0wo/YlxwENxOMjbgoCGiI6ilt+nPlTk8rsDoL90HfdWgv5fRgofvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090553;
	bh=vo8cIroXfnEoeG89vn8T1Lu1D/iGBXVmRgL9pwAie7k=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=HBhBIlpnHuXgMHkf7K62G0OC/HmCbpmLTTAFFlM0XmZiWkwsUvJOMzzd+WnU71MFl
	 6t0S81hI6QJH8QEapZTs0kLQyvcsmj3+foMjVeuFAFSo8nc8mmybeTmpcUi6kqA5Co
	 nrsf8dz6OUHZmXw5HZIP5Of9r6k1l7isP9HmZPTBE/NbkEpeXHHe9FKXdEO+vO1iw3
	 tHI8DMcgYV6hehRZqv391giGUriIfmL0lxhzggSuLRIA3LPRYlU9mQBqfrN8d7pUH3
	 sHV4pjjq3k/mxEB/Ys1NfcibN5btmLiN3EvsxlhFBcD9YLTult1GALqoSmVdkK3H3M
	 mIKbJuDvoG04w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9FBB80FC6;
	Tue,  1 Dec 2026 02:02:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BD9DFD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9C49D60D97
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MUB7J24_A7Sy for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B12B60A63
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XgdOclz1
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7B12B60A63
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:25 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-86210f31496so6075714a34.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090544; x=1796695344; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WkmEn6MfXoD2N18bvSMRD50ZMT6KbYlYp+fosAORcZ0=;
 b=XgdOclz16NaQs4Di8p1Lg6b7Z9BucFp4VvYzf4TfJdZdXOp7TsmFfnSphb4RQjXJ5S
 pZPI2PTtB0KchHLm8eBc/Ld1RSQXpjnLyv9W8WyWxwT/inbaCETBaFjDIFWGbeAEaTGl
 IOD1Pb8OqLH/sKMdREVTS1O0FJwl8A7f5tcfDqgG3ZNZ4c1R2lQnZRCwamY+HIvI1eXC
 3Ap7wo5G0JWRXBCmaY6Pb5jA8PzpKOHXbhoeH9CA3OFaqD+qynqI/ZkXzRHNuFdzy1q3
 uvo0sQde9wFhm/ANWqv3unGSQ3rHBD6PsJcmcQImOcFN3qebBcJAWgu86ZFUGTPtpWXe
 U+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090544; x=1796695344;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WkmEn6MfXoD2N18bvSMRD50ZMT6KbYlYp+fosAORcZ0=;
 b=d8RQ1tuj5M/6TGLu++88arsqR+3iEZNg1dG5eT6MMz4GD124cBOdT/aybCipouK70w
 pRmfla0h9mNtU9lBF4nrflcHWikAy19//JLiXeMAWaYaa1EJISDzhkqy3SHu4MGSvhYz
 HPjvUZYDRVcM+Z9+9I5AfEcaIx6c18JSW3bSu6+m+KJmHmnvTPi/BRl2HNrqkaKlEfpt
 KvtzHM4Kv4sYqidJYZYflSZ1rWSyo3XenKiUYASkVA3CN2TCqDN9Z3+E+dzKNG5WRFF8
 F4HA0qpGQzvwmR/XS/YtsJDBPXttgkJVlI14clFnw3IYTV1VM6C2vQKAqG4ffcYjq3L7
 Z6NA==
X-Gm-Message-State: APuU4Z8CO4VJMY0ajhoec+Pzx4kyMQhpqS474ndC1BLxHo/WaEqe1WXo
 aFAB7Gl/sv8ljUCw+pe/GMlsaSWpX00Mfc/WpEumOAySAGGotq/pUnvSIOvxVvBqXr4=
X-Gm-Gg: AZFdTZfAPj56y5eJA4TGhtVyspjtuC+wnHOjfd1eczfnlDE3YrINRyvqsLScqxECS7w
 NDRdGT0K56/CobRoy93taZVHJrVjIXuDm8A0LeYj2wg3sdxMcf25Te3kp+T/l1jNPoKxIU+zXzv
 6s/jPRSR7fQDstgtGU9dN0/1W88GEMFv5qvoJnDkK3hSsRqTRCRm5Ygr8sg4UHisMe+n/ePVmiB
 Al08uo/uUXVAStakzUKJHjXSs1nv32VWIphhBpLlCByAUCxWJ2nTd91D06vpy05KObSfWWpuPhv
 qPZY0qevc9yR0+3L6MfPOe5cx215pEIxk0CLgYJ9g4BxnFjqnhT3/BH+Z8AF/r63rT0sQ1GtlF9
 DHNxEamtw8stXZJjiU4sL3CvHH/BshgqGXxUirMDo3S98VgUOo+L5t0PYZKn1gUhlM2zysImqnJ
 6ThSGz60pVj0gptWHpXTApuHcYOEnBn3MktZAidPOg69hnDvD/OLSzrSawJghtnw5I1sSsYTCf8
 piTb1K+6EYltXTm75AkuyYwP5ncfUgtvD1SZeqYl26nLHDSp18TuiLB/+yhjwvpO8YEW++tFcRL
 YCUc3NOP+UZ7nCB9qHTghgxjUtj5ylgmuTKLwNWupD72c7XRYJeb1e/lYin677xfbAQGCw/3Eju
 ODxPwtmxDJlV8kv8A4Ps+L3nF3UrrXhSjMnadYvwQw+YPNOVLKpDWXYy2qbNO0ToY4FFTIMh6dH
 urgOVqqpKW5ev/Unsh3PssB5uveDeakE3S3DQSTE2+k7cy951nkG4s4GNgvzsaWiIko+HUbQFFp
 fYx
X-Received: by 2002:a05:6808:2222:b0:4b9:e88f:89dd with SMTP id
 5614622812f47-57a0bb6ee43mr40623992b6e.43.1796090543957; 
 Mon, 30 Nov 2026 18:02:23 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:06 -0700
Message-ID: <20261201020116.1873731-41-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pyyaml: bump to version 6.0.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Geoffrey Ragot <geoffreyragot@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pyyaml/python-pyyaml.hash | 4 ++--
 package/python-pyyaml/python-pyyaml.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pyyaml/python-pyyaml.hash b/package/python-pyyaml/python-pyyaml.hash
index 96450f0858..38b7178cac 100644
--- a/package/python-pyyaml/python-pyyaml.hash
+++ b/package/python-pyyaml/python-pyyaml.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pyyaml/json
-md5  dbc6f815cd75160ccf12e470be1c8d6e  pyyaml-6.0.3.tar.gz
-sha256  d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f  pyyaml-6.0.3.tar.gz
+md5  30499a11f683b3045f6d115c07a4125c  pyyaml-6.0.4.tar.gz
+sha256  e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a  pyyaml-6.0.4.tar.gz
 # Locally computed sha256 checksums
 sha256  8d3928f9dc4490fd635707cb88eb26bd764102a7282954307d3e5167a577e8a4  LICENSE
diff --git a/package/python-pyyaml/python-pyyaml.mk b/package/python-pyyaml/python-pyyaml.mk
index bfbf5276a6..0b2eec78d2 100644
--- a/package/python-pyyaml/python-pyyaml.mk
+++ b/package/python-pyyaml/python-pyyaml.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYYAML_VERSION = 6.0.3
+PYTHON_PYYAML_VERSION = 6.0.4
 PYTHON_PYYAML_SOURCE = pyyaml-$(PYTHON_PYYAML_VERSION).tar.gz
-PYTHON_PYYAML_SITE = https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2
+PYTHON_PYYAML_SITE = https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4
 PYTHON_PYYAML_SETUP_TYPE = setuptools
 PYTHON_PYYAML_LICENSE = MIT
 PYTHON_PYYAML_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
