Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31908606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fnIA5PGz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9ZSRW2l
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EEB140782;
	Fri,  1 Jan 2027 18:06:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zY2UkwDq09M6; Fri,  1 Jan 2027 18:06:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 82BEC4074A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826788;
	b=C+xvmRi7T6SYfOIARC9CxQALEMtWm4vg67gNDdJP9q8N8rv6gOkCk5q78zk3HNAgRw3y
	 b4ah7aoFN4uoRV3BGg7hytQxw0BvIX5rEXl8EWLXJombtxo6FietZfhZhp1harBaMPKuZ
	 AIn6TFuseYWCdzRu/SG3rgJX2Er+3A1aDMzBVKZUciMo/R1lIxWS1LiBN9QofcHnQoYxR
	 ISFN+bnOih76DoLWvOxOzVY3pSaD1TWhZ6KpIbiAkKYxtyZlwBjZ/wFCvLlq0F2E0OH9w
	 NnfwaPK3HCqv1qEAKvS0DahcRXcS3dtJLbNzQhWgQUc0buBrar6PgJc+KnE/D4VGQNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9AdfX45g2MVKa6ht1EIiR8Y20Oh++KQgice6YCCq2P8=;
	b=Fjll6OEGRyeEZl9zUYBUA0MopSNi+kNBpEQuOvn/l0CMno1fEZliiyadH8xtkW1/EzUQ
	 C5J8kA09GPisiXHqcVpNggjQ8Nflt9Md31elQN2e6GhCKzkt0pO2PFN4bLtjrnUt06IWU
	 ttV7kX0NHHE4w3BFEAzZdqeXQznPY4t4EfaBGDuzIyUMSLSu5dEAMhboWNf54JXIFD8C9
	 5udpROihxj+l2oZ11czVoIIK6azizJxyEeLW0rwL2X78fRmfDmy8lJH90FTWte3oYnAkm
	 4BEKR8cltQz/95MO3QL5uHC3JBDV9zGdwKX+bZZUCLfs3knZ9IRdTInPVfaMf0emiCw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9ZSRW2l;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826788;
	bh=9AdfX45g2MVKa6ht1EIiR8Y20Oh++KQgice6YCCq2P8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=fnIA5PGzdAr4sbrYDtG9Q3Oeq2EMvRmLBCk9/qx1d1RYwNVpxQ17/PiwPedI+s9K1
	 kg1p2riaFAMvNyh8HasoA/5tbgg+Uvlmd2OyXht6KKuEZJidkTXp23p05Dd3EYHZNw
	 0xuyENqoZsdZG0gsI5rPwr2X3b4a2Nfp9Jy+3OIvk6+o0enNclW0cPixO69TGfgdzj
	 MfIhErWX463uXGehD6BUh/ipFFWDF6qAqd3QIHhwsJOZz4+9EGGl25tt7JCozZnZSe
	 VerwPdbPiT9EPAlJsnMayKB8y7QmO2vpGRmoTXZWj0I2OnKB16gevlGpTnLz0sCOMj
	 Ccy6DsLB1cPnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82BEC4074A;
	Fri,  1 Jan 2027 18:06:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B3010106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A2E904074A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J72_vqpyMqES for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8C83140902
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=w9ZSRW2l
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C83140902
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:18 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso3584389f8f.2
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826777; x=1799431577; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NYyGsYhlQj1A9A4KIehSlZdeClNqSMH3ZEzgZ1kRzSU=;
 b=w9ZSRW2lZTKCIYaD9X90ccHikkf2TGN4wFOME9qQh9n8KlOCvJ8TijYMgs/jYhS/gp
 BX1D+Tp54OpMKiG1sTcq3fR7Y7IQQ+od1CLDFJIbtxouDzCL5hlfigaXEyCNe2T7M/Xx
 Xb2gGfinp8DyFK8ZkL3Xu4Qnm1fRGJmLQD/6dUuxNBkOS12KK4q/RB/nG3RpDfgm+lHL
 Bm8C24ItZbwPVfSkI+qKfeYD2FHSTFyzoKsaIjJTXLJJxT+fBTGK592tKjXPMraWEcrJ
 6nN2/t2cQ30Gfrnxjf4NzopUqfg04vVrEV0UCOBMh47e8fmPJR4dY17atLdF9hl339Z/
 vwmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826777; x=1799431577;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NYyGsYhlQj1A9A4KIehSlZdeClNqSMH3ZEzgZ1kRzSU=;
 b=q+9dqY3IiB4946NrUXkM9rZtmiwcdV63XzhYyyLKbqgQmXqjlff9HCZo4ptuBgG9OZ
 XDhf1URX3wphjhnpUUNeO9aoCw87BpdE2ajAxuJAlPXcWFK1K6POYd26y+zg2lmndh5r
 4Pn80g+rGcp8TXX/Je1VdGgjDPRlM3cCgJ5+2BP2ULG0SjKLmBLJuWoOdkl4aIlUyQC/
 O1gvKFMNpic5xXBm6NRXCwQ4/lV1Q1dErRLZPxhWPpu6Vn6tYcyC/dgLjCr/xS0DeyOz
 GqBEivQLSnCPdTGXZvUgBNp+z+L+iw+Nw1dA8Acq/CUp6fx01xLh6G2KXJnne7IUhhj/
 DBAQ==
X-Gm-Message-State: AB4q+uEruYH/pCPNoi6EkIpHnGXic89A6weZSpNQgXqf3BOU2iqwNSxU
 RXeOivMiZzipXZ2bJbuk/M3KR4mW7Mzeg90qWOpmSkPmXnIGuKGSFwwaXQtfaQ==
X-Gm-Gg: AZFdTZcxpDG1gIdyXgosMC3tGVjKBdi2G4u6NJYM9wEOaYKEy8zyuCwMmTZ0JqdkmaU
 c/EyCaBBEd61mpWTPJbWhztvTMHPsZv3iKBPBXFIXBGsTmEGD0QmgRhaSiwdEmiobk7jZAF7CWi
 Jyen3/kJwL8M9HJvG6igYe4ka8wtjKXIyAL8NpoyPMwo204a0/tP/KSmRsV1hfVAo9tXpkSU7J/
 vh0SFpUhZhZpfVXlCOWLmW685iKpxVqokg7h4eO3jUTDSYdDd+XWxELO82C/zy48/21hpJUUJiT
 zra6q8rXAEbJVAAvNwSWAS+h9ObdD+eI8uD8tcpiTCBx6IvPgB59fLb2gyBLQv0+ZJh9cumcT8s
 Wt4xKEj3hdZWX1M3kp0zDItUWUMELWcMtLINI5WWZXUJp2QFwkbRWEtM4hslI0FKCscstvdQ/61
 AWO4zmx87ELDHNqKaPlfTocKrA/2L+YKzMtKxIuj0g0Y5uNQl2NQYGsXPpi4UPrIbXtMbGUwSFk
 RGnZ3P9yeeNqGIc2Jr0RgDmxJis0NiAQHd9X+FfC3kxhvLCZq3DQx5hzP7Y3tJuc3JbvLc/v89d
 aBcQjTjnfMi24pgLtGxdvEaxAWv6tzQZvSO7eLsSeI8vmpsCEMxfKADytqkshNidwU0FVQZHS9f
 0EmZtmgNoA47h+fUxwQ==
X-Received: by 2002:a05:6000:2f89:b0:4f1:5817:ae2b with SMTP id
 ffacd0b85a97d-4f15817af3fmr34504660f8f.2.1798826776911; 
 Fri, 01 Jan 2027 10:06:16 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:16 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:06:04 +0100
Message-ID: <20270101180604.3981957-9-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 8/8] package/python-py4web: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Vincent Cruz <mooz@blockos.org>, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	NUMERIC_HTTP_ADDR,SPF_HELO_PASS,USER_AGENT_GIT,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

py4web is a web framework for database driven web applications. It is
the successor of web2py. The package installs it from its PyPI sdist.

py4web ships its applications as zip files. "py4web setup" unpacks
them, and asks for the dashboard password on the terminal. The package
does this at build time instead, so that the target needs no setup:

- it unpacks the _default application, and the _dashboard application
  when enabled, in /var/www/py4web/apps. Then it removes the zip files
  of the applications, but keeps the two that "py4web new_app" and the
  dashboard use to create new applications;
- it writes the dashboard password in /var/www/py4web/password.txt,
  hashed as "py4web set_password" does. The hash is made with
  host-python-pydal, as python-web2py does for its admin password.

py4web starts at boot, as the www-data user, with this password file.

Installing the dashboard is optional, and off by default: with the
password, anyone who can reach py4web can change the applications, and
so run code on the target. The password is a configuration option. Its
default is "py4web", as python-web2py uses "web2py".

colorama and wheel are not selected: click uses colorama only on
Windows, and py4web does not use wheel at runtime.

The runtime test:

- logs in to the dashboard with a wrong password, then with the
  password set in the configuration;
- checks that a second start of the service finds the running server,
  and that nothing answers once the service is stopped;
- runs py4web on the console, and waits for it to print
  "Listening on http://127.0.0.1:8000/".

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/python-rocket3: new package
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-2-angelo.compagnucci@gmail.com/
  - package/python-pydal: security bump to version 20270101.2
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-3-angelo.compagnucci@gmail.com/
  - the other patches of this series

 DEVELOPERS                                    |  2 +
 package/Config.in                             |  1 +
 package/python-py4web/Config.in               | 65 ++++++++++++++++
 package/python-py4web/S51py4web               | 64 ++++++++++++++++
 package/python-py4web/py4web.service          | 12 +++
 package/python-py4web/python-py4web.hash      |  5 ++
 package/python-py4web/python-py4web.mk        | 75 +++++++++++++++++++
 .../tests/package/test_python_py4web.py       | 74 ++++++++++++++++++
 8 files changed, 298 insertions(+)
 create mode 100644 package/python-py4web/Config.in
 create mode 100644 package/python-py4web/S51py4web
 create mode 100644 package/python-py4web/py4web.service
 create mode 100644 package/python-py4web/python-py4web.hash
 create mode 100644 package/python-py4web/python-py4web.mk
 create mode 100644 support/testing/tests/package/test_python_py4web.py

diff --git a/DEVELOPERS b/DEVELOPERS
index ac2d9c6758..89fd4da683 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -263,6 +263,7 @@ F:	package/python-minimalmodbus/
 F:	package/python-ombott/
 F:	package/python-pillow/
 F:	package/python-pluralize/
+F:	package/python-py4web/
 F:	package/python-pycryptodome/
 F:	package/python-pydal/
 F:	package/python-renoir/
@@ -290,6 +291,7 @@ F:	support/testing/tests/package/sample_python_matplotlib_qt6.py
 F:	support/testing/tests/package/sample_python_pyside6.py
 F:	support/testing/tests/package/sample_python_web2py.py
 F:	support/testing/tests/package/test_python_matplotlib.py
+F:	support/testing/tests/package/test_python_py4web.py
 F:	support/testing/tests/package/test_python_pyside6.py
 F:	support/testing/tests/package/test_python_web2py.py
 F:	support/testing/tests/package/test_qt6.py
diff --git a/package/Config.in b/package/Config.in
index 172593e254..5228f30008 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1326,6 +1326,7 @@ menu "External python modules"
 	source "package/python-pudb/Config.in"
 	source "package/python-pure-eval/Config.in"
 	source "package/python-py/Config.in"
+	source "package/python-py4web/Config.in"
 	source "package/python-pyaes/Config.in"
 	source "package/python-pyalsa/Config.in"
 	source "package/python-pyaml/Config.in"
diff --git a/package/python-py4web/Config.in b/package/python-py4web/Config.in
new file mode 100644
index 0000000000..8927e4b8a1
--- /dev/null
+++ b/package/python-py4web/Config.in
@@ -0,0 +1,65 @@
+config BR2_PACKAGE_PYTHON_PY4WEB
+	bool "python-py4web"
+	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS # python-cryptography, python-watchfiles
+	select BR2_PACKAGE_PYTHON_CLICK # runtime
+	select BR2_PACKAGE_PYTHON_CRYPTOGRAPHY # runtime
+	select BR2_PACKAGE_PYTHON_OMBOTT # runtime
+	select BR2_PACKAGE_PYTHON_PATHSPEC # runtime
+	select BR2_PACKAGE_PYTHON_PLURALIZE # runtime
+	select BR2_PACKAGE_PYTHON_PORTALOCKER # runtime
+	select BR2_PACKAGE_PYTHON_PYCRYPTODOME # runtime
+	select BR2_PACKAGE_PYTHON_PYDAL # runtime
+	select BR2_PACKAGE_PYTHON_PYGMENTS # runtime
+	select BR2_PACKAGE_PYTHON_PYJWT # runtime
+	select BR2_PACKAGE_PYTHON_RENOIR # runtime
+	select BR2_PACKAGE_PYTHON_REQUESTS # runtime
+	select BR2_PACKAGE_PYTHON_ROCKET3 # runtime
+	select BR2_PACKAGE_PYTHON_THREADSAFEVARIABLE # runtime
+	select BR2_PACKAGE_PYTHON_TORNADO # runtime
+	select BR2_PACKAGE_PYTHON_WATCHFILES # runtime
+	select BR2_PACKAGE_PYTHON_YATL # runtime
+	select BR2_PACKAGE_PYTHON3_SQLITE # runtime
+	select BR2_PACKAGE_PYTHON3_SSL # runtime
+	select BR2_PACKAGE_PYTHON3_ZLIB # runtime
+	help
+	  py4web is a web framework for rapid development of efficient
+	  database driven web applications. It is an evolution of
+	  web2py.
+
+	  The applications are installed in /var/www/py4web/apps, and
+	  py4web starts at boot on port 8000. python-web2py uses the
+	  same port: enable only one of them.
+
+	  https://py4web.com
+
+if BR2_PACKAGE_PYTHON_PY4WEB
+
+config BR2_PACKAGE_PYTHON_PY4WEB_INSTALL_DASHBOARD
+	bool "install the dashboard application"
+	# The password is hashed at build time by pydal, with
+	# hashlib.pbkdf2_hmac(). Since python 3.12, it needs openssl.
+	select BR2_PACKAGE_HOST_PYTHON3_SSL
+	help
+	  Install the _dashboard application, the administration
+	  panel of py4web, at /_dashboard.
+
+	  py4web listens on all the network interfaces. With the
+	  password, anyone who can reach it can change the
+	  applications, and so run code on the target. Change the
+	  default password.
+
+config BR2_PACKAGE_PYTHON_PY4WEB_PASSWORD
+	string "dashboard password"
+	default "py4web"
+	depends on BR2_PACKAGE_PYTHON_PY4WEB_INSTALL_DASHBOARD
+	help
+	  The password of the dashboard. It is stored hashed in
+	  /var/www/py4web/password.txt.
+
+	  Note: "$" signs must be doubled, otherwise make would try to
+	  expand them.
+
+	  The password appears as is in the .config file, and may
+	  appear in the build log.
+
+endif
diff --git a/package/python-py4web/S51py4web b/package/python-py4web/S51py4web
new file mode 100644
index 0000000000..abf05009c6
--- /dev/null
+++ b/package/python-py4web/S51py4web
@@ -0,0 +1,64 @@
+#!/bin/sh
+
+DAEMON="py4web"
+PIDFILE="/var/run/$DAEMON.pid"
+
+PY4WEB_ARGS="run --yes --host 0.0.0.0 --port 8000 --password_file /var/www/py4web/password.txt /var/www/py4web/apps"
+
+# shellcheck source=/dev/null
+[ -r "/etc/default/$DAEMON" ] && . "/etc/default/$DAEMON"
+
+start() {
+	printf "Starting %s: " "$DAEMON"
+	# shellcheck disable=SC2086 # we need the word splitting
+	start-stop-daemon --start --background --make-pidfile \
+		--pidfile "$PIDFILE" --chuid www-data \
+		--exec /usr/bin/python -- "/usr/bin/$DAEMON" $PY4WEB_ARGS
+	status=$?
+	if [ "$status" -eq 0 ]; then
+		echo "OK"
+	else
+		echo "FAIL"
+	fi
+	return "$status"
+}
+
+# py4web is a python script, so the process to look for is python.
+stop() {
+	printf "Stopping %s: " "$DAEMON"
+	start-stop-daemon --stop --pidfile "$PIDFILE" --exec /usr/bin/python
+	status=$?
+	if [ "$status" -ne 0 ]; then
+		echo "FAIL"
+		return "$status"
+	fi
+	# Wait up to 10 seconds for the process to exit.
+	tries=10
+	while start-stop-daemon --stop --test --quiet --pidfile "$PIDFILE" \
+		--exec /usr/bin/python; do
+		if [ "$tries" -eq 0 ]; then
+			echo "FAIL"
+			return 1
+		fi
+		sleep 1
+		tries=$((tries - 1))
+	done
+	rm -f "$PIDFILE"
+	echo "OK"
+}
+
+restart() {
+	stop
+	start
+}
+
+case "$1" in
+	start|stop|restart)
+		"$1";;
+	reload)
+		# Restart, since there is no reload feature
+		restart;;
+	*)
+		echo "Usage: $0 {start|stop|restart|reload}"
+		exit 1
+esac
diff --git a/package/python-py4web/py4web.service b/package/python-py4web/py4web.service
new file mode 100644
index 0000000000..9aac5435e0
--- /dev/null
+++ b/package/python-py4web/py4web.service
@@ -0,0 +1,12 @@
+[Unit]
+Description=py4web web framework
+After=network.target
+
+[Service]
+Type=simple
+User=www-data
+ExecStart=/usr/bin/py4web run --yes --host 0.0.0.0 --port 8000 --password_file /var/www/py4web/password.txt /var/www/py4web/apps
+Restart=on-failure
+
+[Install]
+WantedBy=multi-user.target
diff --git a/package/python-py4web/python-py4web.hash b/package/python-py4web/python-py4web.hash
new file mode 100644
index 0000000000..2eb5cd9cbd
--- /dev/null
+++ b/package/python-py4web/python-py4web.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/py4web/json
+md5  c265c5f90f3163bc275eef2cc5b31a3a  py4web-1.20270101.2.tar.gz
+sha256  3b554d28074231b450e68c46dc8269f80c9dc489fe370e50e69b2f48211f5913  py4web-1.20270101.2.tar.gz
+# Locally computed sha256 checksums
+sha256  10d7be4fc34f7a645646e11e3795b224ea7ce7b08f08ed406ae946793b2576d2  LICENSE.md
diff --git a/package/python-py4web/python-py4web.mk b/package/python-py4web/python-py4web.mk
new file mode 100644
index 0000000000..3307affbe7
--- /dev/null
+++ b/package/python-py4web/python-py4web.mk
@@ -0,0 +1,75 @@
+################################################################################
+#
+# python-py4web
+#
+################################################################################
+
+PYTHON_PY4WEB_VERSION = 1.20270101.2
+PYTHON_PY4WEB_SOURCE = py4web-$(PYTHON_PY4WEB_VERSION).tar.gz
+PYTHON_PY4WEB_SITE = https://files.pythonhosted.org/packages/f0/ae/ff4e5342709829c320065f526ccb0ca93890b771708e45bf584528b820c7
+PYTHON_PY4WEB_SETUP_TYPE = setuptools
+PYTHON_PY4WEB_LICENSE = BSD-3-Clause
+PYTHON_PY4WEB_LICENSE_FILES = LICENSE.md
+
+PYTHON_PY4WEB_APPS = _default
+
+ifeq ($(BR2_PACKAGE_PYTHON_PY4WEB_INSTALL_DASHBOARD),y)
+PYTHON_PY4WEB_APPS += _dashboard
+PYTHON_PY4WEB_DEPENDENCIES += host-python-pydal
+
+# The same hash as "py4web set_password" writes.
+define PYTHON_PY4WEB_INSTALL_PASSWORD
+	$(HOST_DIR)/bin/python3 -c 'import sys, pydal.validators; \
+		alg = "pbkdf2(210000,20,sha512)"; \
+		crypt = pydal.validators.CRYPT(digest_alg=alg); \
+		print(crypt(sys.argv[1])[0], end="")' \
+		$(BR2_PACKAGE_PYTHON_PY4WEB_PASSWORD) \
+		> $(TARGET_DIR)/var/www/py4web/password.txt
+endef
+endif
+
+# "py4web setup" unpacks the applications from zip files, and asks for
+# the dashboard password. Do it here instead, so that the target needs
+# no setup.
+define PYTHON_PY4WEB_INSTALL_APPS
+	mkdir -p $(TARGET_DIR)/var/www/py4web/apps
+	touch $(TARGET_DIR)/var/www/py4web/apps/__init__.py
+	$(foreach app,$(PYTHON_PY4WEB_APPS),
+		rm -rf $(TARGET_DIR)/var/www/py4web/apps/$(app)
+		$(HOST_DIR)/bin/python3 -m zipfile -e \
+			$(@D)/py4web/assets/py4web.app.$(app).zip \
+			$(TARGET_DIR)/var/www/py4web/apps/$(app)
+	)
+	$(PYTHON_PY4WEB_INSTALL_PASSWORD)
+endef
+PYTHON_PY4WEB_POST_INSTALL_TARGET_HOOKS += PYTHON_PY4WEB_INSTALL_APPS
+
+# The applications are unpacked above. Only keep the zip files that
+# "py4web new_app" and the dashboard use to create new applications.
+define PYTHON_PY4WEB_REMOVE_APP_ZIPS
+	find $(TARGET_DIR)/usr/lib/python$(PYTHON3_VERSION_MAJOR)/site-packages/py4web/assets \
+		-name 'py4web.app.*.zip' \
+		! -name 'py4web.app._minimal.zip' \
+		! -name 'py4web.app._scaffold.zip' \
+		-delete
+endef
+PYTHON_PY4WEB_POST_INSTALL_TARGET_HOOKS += PYTHON_PY4WEB_REMOVE_APP_ZIPS
+
+define PYTHON_PY4WEB_INSTALL_INIT_SYSV
+	$(INSTALL) -D -m 0755 package/python-py4web/S51py4web \
+		$(TARGET_DIR)/etc/init.d/S51py4web
+endef
+
+define PYTHON_PY4WEB_INSTALL_INIT_SYSTEMD
+	$(INSTALL) -D -m 0644 package/python-py4web/py4web.service \
+		$(TARGET_DIR)/usr/lib/systemd/system/py4web.service
+endef
+
+# py4web runs as www-data (uid 33, gid 33, from the default skeleton).
+# It writes in the apps folder: its session secret, the databases, and
+# the applications changed from the dashboard.
+define PYTHON_PY4WEB_PERMISSIONS
+	/var/www/py4web r 750 33 33 - - - - -
+endef
+
+$(eval $(python-package))
diff --git a/support/testing/tests/package/test_python_py4web.py b/support/testing/tests/package/test_python_py4web.py
new file mode 100644
index 0000000000..d5ae23f052
--- /dev/null
+++ b/support/testing/tests/package/test_python_py4web.py
@@ -0,0 +1,74 @@
+import json
+import os
+import time
+
+from tests.package.test_python import TestPythonPackageBase
+
+
+class TestPythonPy3Py4web(TestPythonPackageBase):
+    __test__ = True
+    config = TestPythonPackageBase.config + \
+        """
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_PY4WEB=y
+        BR2_PACKAGE_PYTHON_PY4WEB_INSTALL_DASHBOARD=y
+        BR2_PACKAGE_PYTHON_PY4WEB_PASSWORD="buildroot"
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_SIZE="200M"
+        """
+    timeout = 120
+
+    # The root filesystem is too big for an initramfs
+    def login(self):
+        ext2_file = os.path.join(self.builddir, "images", "rootfs.ext2")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-drive", "file=%s,if=scsi,format=raw" % ext2_file],
+                           kernel_cmdline=["rootwait", "root=/dev/sda"])
+        self.emulator.login()
+
+    def login_dashboard(self, password):
+        data = json.dumps({"password": password})
+        cmd = "wget -q -O - --header 'Content-Type: application/json' "
+        cmd += "--post-data '%s' " % data
+        cmd += "http://127.0.0.1:8000/_dashboard/login"
+        output, exit_code = self.emulator.run(cmd, timeout=self.timeout)
+        self.assertEqual(exit_code, 0)
+        return json.loads("".join(output))["user"]
+
+    def test_run(self):
+        self.login()
+
+        # S51py4web starts py4web at boot: wait for it to answer.
+        for attempt in range(60):
+            cmd = "wget -q -O - http://127.0.0.1:8000/ > /dev/null"
+            _, exit_code = self.emulator.run(cmd, timeout=self.timeout)
+            if exit_code == 0:
+                break
+            time.sleep(2)
+        else:
+            self.fail("Timeout while waiting for py4web")
+
+        self.assertFalse(self.login_dashboard("wrong"))
+        self.assertTrue(self.login_dashboard("buildroot"))
+
+        # A second start must find the running server.
+        _, exit_code = self.emulator.run("/etc/init.d/S51py4web start")
+        self.assertNotEqual(exit_code, 0)
+
+        # Stop the service: nothing answers anymore.
+        _, exit_code = self.emulator.run("/etc/init.d/S51py4web stop")
+        self.assertEqual(exit_code, 0)
+        cmd = "wget -q -O - http://127.0.0.1:8000/ > /dev/null"
+        _, exit_code = self.emulator.run(cmd, timeout=self.timeout)
+        self.assertNotEqual(exit_code, 0)
+
+        # Run py4web on the console: the test ends when the server says
+        # that it listens.
+        cmd = "py4web run --yes"
+        cmd += " --password_file /var/www/py4web/password.txt"
+        cmd += " /var/www/py4web/apps"
+        self.emulator.qemu.sendline(cmd)
+        timeout = self.timeout * self.emulator.timeout_multiplier
+        self.emulator.qemu.expect("Listening on http://127.0.0.1:8000/",
+                                  timeout=timeout)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
