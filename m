Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C844C606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aww0Hwjd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jm2fssjE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5C7E804EB;
	Fri,  1 Jan 2027 17:58:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ptAAuzMf-cvO; Fri,  1 Jan 2027 17:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CAA7880A7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826337;
	b=spzN3BTI28Ct27xZvcID5/2uDlUICWu1OYty9yhY+FfAe2gsQADeP1WfE2csjzfAD/2d
	 LnqiMXcPwhdXeWB8Gh+wZpnf3idwEwNMVL1Q3UT7nr1PBT23S9Bai09eXQDu5EeKeuBgb
	 A8WyTDqGwukycPW/Z9ppTXarNwdiItEGJO+O/XXINQ23TuqGeiFKXsLBVQeGVxhRnM+0p
	 ScfUwUPFZTLiUbUPuU9x/UtfOtkaCee5vRtc0mZ78JNOqL4hkZFLgqLrudPU4WyQbVJjx
	 7km87OsOzfvQ5wVTQWNmujbEGPt+yjA1UNc46ljW8FsHLPDHWNMxfDbyUWo8+dfzvgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=grzaTmaEkzDc3tzQSQOUK24lNrNP3Rw0H9MVpZdWyN4=;
	b=qNYer9ix2FAdFjO9EDAZw6ZF4OHtXOAfBAWq+mSagCxbQhkA9EOVhzYvNAUJOWu3TW14
	 KyuR6eO9me4MIpZGZ9abUfSgWR11i4n1AA7sS9muH2U2GfE+5/jehPxGl0IloQQFj2ZPg
	 aCcn8084NQLkAdZYZzDPeWN16IS8iuKqnsWZg8rzdv9T8Ek7Fdm3/rn+kv4RbtRHg3wvq
	 HTWqJa0MKm9n4SS5Tz47Eo3h6AiBkJBToRuf2pLZS2VWWg4xAqjSWxj86MPbHeCz1Ki5M
	 B2Tq9qj14Pak0aZrlrGimcT9qbldQKdCzGIOLNzth3CICvIhh6qaamSFIiYOKRjyB4w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826337;
	bh=grzaTmaEkzDc3tzQSQOUK24lNrNP3Rw0H9MVpZdWyN4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=aww0HwjdqSCSmR3t/jJ3A5H9VHk98ZuE/fH61TAXXtFhdWn2uZA6N85ciwdrwSBly
	 fVtV/dTJBTTBZxfZQbg22RXkMwwhcngP0NqUfX4Pk5UCdwdYgfwJCDVkt5CCP8+iim
	 MB4/YSQ28Tje/lia+NGFqWZskxUt/hO6CxAX8DbETWipZLP9wOu5f9BUAUUHCwFAwH
	 iJP2OPWTZNV3ZcZrxFCPAIkswf00jKfSJk8t7/4MHcvrBE1oB4mWzlKMACHuVEh/qw
	 BzDCfCG3Uqym9VYtqOQ6GNODo4CxpIjGblRTyrRO+sxudUHhUP+S4cVh56yVNlRjFg
	 MEtgFx5m7B7Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAA7880A7B;
	Fri,  1 Jan 2027 17:58:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D7440D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BC6264053C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VtliX3QEj6_B for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:58:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 75E8340536
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Jm2fssjE
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 75E8340536
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:53 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso5451244f8f.2
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 09:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826332; x=1799431132; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U7DhqCWMBUThRcUnw+XiZrOQ5EUFT5IM6dJDAhKlBRU=;
 b=Jm2fssjEytoDGdHNVLqSrIIAFoF9ZJhZgFk1rH8sRag36merSTDpiSWdhej2ZPfYOs
 LRIQi3i+gFISlnoTQVotcuqIqPLf9ySTsZhxmYSLtnshhk5ah8nk/rEjhiPCOxYMBVM4
 hPjtFxJ5aZn+qf82WP9Zlj207/rlDaM2NMRG90gzhPrEl05AStnbey7qsRO+7F7efNki
 YUkwi9lSwqHEIfnnkpoc36zPEqeaCvFR5T5tbla/GtfcK8caEw9VJeMWH//su19ndVr8
 5DeIK/9hWUmVNqOYCsneKdU+/6DzOdmExczWXBL48JUJwKzzaAww7JKUxPUleh6QzSNb
 VEQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826332; x=1799431132;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U7DhqCWMBUThRcUnw+XiZrOQ5EUFT5IM6dJDAhKlBRU=;
 b=atJQDh5kzGzPySzFZRy6tJM0j5BVKHVNuOLN0k6JOj0zC0ucEzeu5xLaUKLxcJuSpD
 /4P3cysmq1jmq9Cfnu21HmGFA5e99uVaeB0tbSUFMUG+F763dyQAiEHauZ1curiGJ2Eu
 9iDfG3yHILTMQjKkg4Lo10GXGf7XkCSY/wEP0CsAxQ4tZ7+pmM5d8EWyfUE99mau0UOE
 /Q5oEsYbEAh8RkT1tl/ZB4bY6xCihjl58G65bPFYaNyvBoq9Us+RDS2LGDvQMS0HkHJj
 8OmIAdNl50GZbwqz4WdH5ecfxxkhAwoQmSY2MUaPpE4k/gxzIJdenIWpr6lJfg4Kl+sq
 7DYg==
X-Gm-Message-State: AB4q+uHIlM2J/58KuaLjpidSPlA3UGC5maMXhwK7czKNqxSx+QTaGN94
 Cz2MTAdmQ4eGjBKFbv9uEsSdQYLxjseO0STqza89PHGr6xyQQS7UPD8K+RlsLQ==
X-Gm-Gg: AZFdTZdOmxbiBKJkRaGUTkzxWhoKhbSZmFusUwwFqWJjbF/kIK4i+mIFkQpxHc7pCKm
 j1aJcXsYKFx54MKkDcLTSulN9uWlfHF6qfKrjYeFZmT9OQYpL8JQYUnissBhTE9fq//QENX2bNi
 eAGDgcfqlZrshh6I2hSErjs46hEp2qSRzeETT3KtwBwyvr5DAAuNe0yBu7UdK9REwK5ucbkRaVD
 ggYG8GSniooqspar0q0YHPGHv0EQviPNGeb8gZI7lxUTJoZ4YjRPvGKYPaAukc9+aXWWeTcL4eA
 rB83RcBTa6/TtdVG+qLHbdTDqlGf21dkok2+/kXQGUS0xOT9Z7yuq48Mz7f0TNyJDcVmvCMlFiE
 kzrj5Zi5mHWVDr1nQkoSF53/Lg58XJCrTBlRnz5BaLKTrYTn9+DDUD3scPOM17KOsarIX8BOdck
 nvRSG+l6a7AoRbUuJ/Y35swTlZAwi5u9Lchyou+bMkLX9jzGK1LF12g8nXeuE4cKvr9nTQAmJhR
 KPt2ihhF6eAT3fdKZagPASIdopnsx4zDon63MkD15KscOnj1MO11HAEh0VEkypTwgETr6jAxWXf
 3kenHALst+VOMpJ4Qqe43zfOg2S0LNdnZdKMaxsj1BHEq8jDy04YNdapkxYf+L69p/h5SJQUxtq
 wp26xNPW4a3hgvw61LA==
X-Received: by 2002:a5d:4851:0:b0:4ef:e4e8:3243 with SMTP id
 ffacd0b85a97d-4f00def1008mr36711795f8f.35.1798826331929; 
 Fri, 01 Jan 2027 09:58:51 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm60557272f8f.45.2027.01.01.09.58.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:58:51 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 18:58:43 +0100
Message-ID: <20270101175848.3860286-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
References: <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 2/6] package/python-rocket3: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rocket3 is a multi-threaded WSGI web server, used by web2py, which
bundles it as a git submodule.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - none

Changes v2 -> v3:
  - none

Changes v1 -> v2:
  - new patch

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261119095629.1990220-2-angelo.compagnucci@gmail.com/

 DEVELOPERS                                 |  1 +
 package/Config.in                          |  1 +
 package/python-rocket3/Config.in           |  8 ++++++++
 package/python-rocket3/python-rocket3.hash |  5 +++++
 package/python-rocket3/python-rocket3.mk   | 15 +++++++++++++++
 5 files changed, 30 insertions(+)
 create mode 100644 package/python-rocket3/Config.in
 create mode 100644 package/python-rocket3/python-rocket3.hash
 create mode 100644 package/python-rocket3/python-rocket3.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 04e48a73b7..10d2de6dc8 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -262,6 +262,7 @@ F:	package/python-matplotlib/
 F:	package/python-minimalmodbus/
 F:	package/python-pillow/
 F:	package/python-pydal/
+F:	package/python-rocket3/
 F:	package/python-spidev/
 F:	package/python-web2py/
 F:	package/qpdf/
diff --git a/package/Config.in b/package/Config.in
index ba80002708..77f4a189af 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1407,6 +1407,7 @@ menu "External python modules"
 	source "package/python-rfc3987/Config.in"
 	source "package/python-rgbmatrix/Config.in"
 	source "package/python-rich/Config.in"
+	source "package/python-rocket3/Config.in"
 	source "package/python-rpds-py/Config.in"
 	source "package/python-rpi-gpio/Config.in"
 	source "package/python-rpi-ws281x/Config.in"
diff --git a/package/python-rocket3/Config.in b/package/python-rocket3/Config.in
new file mode 100644
index 0000000000..5e7a636613
--- /dev/null
+++ b/package/python-rocket3/Config.in
@@ -0,0 +1,8 @@
+config BR2_PACKAGE_PYTHON_ROCKET3
+	bool "python-rocket3"
+	select BR2_PACKAGE_PYTHON3_SSL # runtime
+	help
+	  A multi-threaded WSGI compliant and secure web server, used
+	  by web2py.
+
+	  https://github.com/web2py/rocket3
diff --git a/package/python-rocket3/python-rocket3.hash b/package/python-rocket3/python-rocket3.hash
new file mode 100644
index 0000000000..b00553fcdb
--- /dev/null
+++ b/package/python-rocket3/python-rocket3.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/rocket3/json
+md5  4bd413cb4a6ca32fc4d27046fda804da  rocket3-20260526.0.tar.gz
+sha256  5828422badec10e45bf18f837f14d3022c98b19ac66dbb8fbaafdb17f8d4cdb3  rocket3-20260526.0.tar.gz
+# Locally computed sha256 checksums
+sha256  1f711e93f1e0c2eec576e2e60597dc2ed6f0a661e4749c6b8a39f0d4a72be468  LICENSE.txt
diff --git a/package/python-rocket3/python-rocket3.mk b/package/python-rocket3/python-rocket3.mk
new file mode 100644
index 0000000000..00e1f07ed6
--- /dev/null
+++ b/package/python-rocket3/python-rocket3.mk
@@ -0,0 +1,15 @@
+################################################################################
+#
+# python-rocket3
+#
+################################################################################
+
+PYTHON_ROCKET3_VERSION = 20260526.0
+PYTHON_ROCKET3_SOURCE = rocket3-$(PYTHON_ROCKET3_VERSION).tar.gz
+PYTHON_ROCKET3_SITE = https://files.pythonhosted.org/packages/ca/f7/fed13d11a5c93e19daddf1fa73ce09fcdb58b43ce2ae95a653150dd3bcca
+PYTHON_ROCKET3_SETUP_TYPE = setuptools
+PYTHON_ROCKET3_LICENSE = BSD-3-Clause
+PYTHON_ROCKET3_LICENSE_FILES = LICENSE.txt
+
+$(eval $(python-package))
+$(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
