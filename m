Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1E5606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gGGQhIXa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvSg6rXB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DB3060672;
	Tue, 29 Dec 2026 14:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QVsdxArzmsGq; Tue, 29 Dec 2026 14:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F3A1B6068B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554179;
	b=HjXP/kP4cmmanondM2tK2+NgMWKcyqH11JSdP9GDI1PQtX2QBx4na5m0RhFyBIN5FDOm
	 GtLFsLqizRlauK/oAz0jccN/tiFOn4raNsnNwfKusSRC8d89QFOCNVVO1Sz+l3IDjNyot
	 dcM0nQsGBWIT2KnfgtEq0AuqCHjaSa/LBALmBmqTKXgOMKgpMvQTjliWls6Ajr2W22m9d
	 v81ToiP9U8O3kvEQHuEkINum+WTG21YKtsoABBiv9TIf934U4i/6JOr2B2TqFnj3bBunm
	 OSf+caCHZgLs2yzUHhGl9vGIKGjd+ALlRp21SMXQ/Peu4V0nbT0CGiz/65ZeDYdWhaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VOienvmrlBLkY+2rUWU+km3IR7lF+vgGsej2lL1uw0k=;
	b=Zv0yrI7+qJnFzsOfHjrGpefJLKGfSbqBN6ns6USAYKtWPptar4QAPaTH/VrcUw4cQJsu
	 PDgXidPCRcbTEPm6Pbg3ZN1KgW1H7qmRxe0fmDeUWQ+1eUHw29MsLkIdC4ghFx0b9kPxP
	 Q6fGHiN4o2Zgr7wSBwDIHo8qjch5XpT4NErYmBDii2c0XsG+JseD319EE7rt8IuNDBfIy
	 iRcI6spMB+cylH6kGmtIDvvZLunEZPOeuaHWOQyAOy71yqPiw162MYxSpAHnEozMoH/J1
	 cOuCbMgZZQ7Sqmd2EGfhHBm9F3FNhDclJWsncruJtQctH+XQTYHRUJvBnbIK88kUfGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554179;
	bh=VOienvmrlBLkY+2rUWU+km3IR7lF+vgGsej2lL1uw0k=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gGGQhIXafvkEl6piY374rgLpiPQI4HQIF/yMmBGSJ6WYletbhLyRWtThCxRbq5Y7g
	 2cszAS8HnhUqPl3cw1CAd9dLh/NMi7olBIug/yQPDd8V69cneEfXI7ONCB8+mfvqfU
	 Pa8ETXAhxKJaCpMVfauuPwzUlfJFsHviKsF9H6svQ9WPT3ck1bkT1KX3uvQTkWMunZ
	 DUpOSUA1I0cIa5z37xYBwynSDy+Xev+W4S29tX59lLNn9oeh1Yvbx3NN3TcUuM5lqM
	 UUvS0DnB2J4r7goIOr78vFsld8hIad9ASRv/p7B/Te/Zqpg0/md8bdPxrYpCrHYUS9
	 seYWBAgyfFLqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F3A1B6068B;
	Tue, 29 Dec 2026 14:22:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B8F252A8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:22:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B67DE4008F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:22:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZDkji0Bc_sAZ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:22:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 89A8D4006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bvSg6rXB
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 89A8D4006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:22:56 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so57435835e9.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554174; x=1799158974; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dub7JSkx5RG169GJqVdPRG8BOZxB/63vssLPL9jrZvA=;
 b=bvSg6rXBHjwJwzMg4+IXx5hdbp5PlqPoBp65IbjBvEj1zqzC4LFGke3M7h/to7n8MX
 HsULEdsNyABx6EqgDrPzCyap/ptZQd+uyYPQQTn7etBwFBLYS79MTVb3V50wPTc93LHv
 dFZnnTw3KVcWwt+MS3qonBp7NFDFJZTk8QabAOCuUCeru7yxS5TrEphgedOaFdoSBsuZ
 GXAuVolNOXj+CVUWdkEjG96zZX3VSoGKJu/YtRlCVz/cOpREjYrbx1EzBaltP220uD5b
 JU7gZkM/QJOPyZLcBZ8yHZF+8AbmmVbMl1jOE4Ma5oj63/82M+yp/Eof8ttcumnOQDdp
 0m7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554174; x=1799158974;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dub7JSkx5RG169GJqVdPRG8BOZxB/63vssLPL9jrZvA=;
 b=EvFAgsrImPWKtr0RLjcTweq6GJvtNRODpZOvkxfwJvQ9jQ4rQPuSh7C4IsUcGAFgq9
 s2ooJY4JaTfdyaUsuUXR3GglJu4KRP1uRLfeluUwNBJJ9swY+M2chh7cgEaKSAQOEQX6
 O4I1p53UKfR3/Dzd4egtrmoTgL+srNmG8TEl4Hb/t2XgIVfZVyHsrqhwC4Ic68eAgPII
 /SV9xRDw2gRk/BVASvHm07DmH48pExP+79ScevZXBjpd0isFUTYvoGyksBnYb880ehBq
 UXDsdFPI1InTvS+QkqvPOpD3BABeDYqBVEVQItIVq3btsDGXABA2ir3/FV9u36qBkWF5
 OGCA==
X-Gm-Message-State: AB4q+uFfPzA/E1h25qu6m6poO4CQPHRKnKJbeFeaZXFXvReO7nvtOiP0
 MI8Bs92864o5gjoyN2/YvZtd8PGQNWgfGQ+iv39Rvdc1ZtwAxfnIhG+Q08kHJVuc
X-Gm-Gg: AZFdTZcRE3OoeS6mw6JNlkQeDP661C+w3snqoICoIBzDjhQOxbNp6UV7cTppH7kVj0h
 UnU8v6mriy4onAAjaub6CVZmJuz8EMlSHXLu0ibYw9G+uQLy7Vzc1lbt7VfyzWJMyzHMpEMn+GR
 6mV7mdnsDupS/BGIuiiaEW3KZ3Pzlw/K2sGr9GQTWXU8NMKSK8WUnPyOt+kOymTAUeZBu9MdE4r
 cdHrVi9YjG/piracLETYmCE6KyIWV8TytTXI70iK839I1m3SP9Ol01uVWgcJ1uMZ00cic3Mfi3G
 pcFbYp0PkB0WuevgBRzrAqv0LO4JtOOkP4KdAqdmpRusiaadb1kD+8ESO2w15taGFCklrOj+oJ5
 s4c+LXp3Vbh063zI4111hPYESCudWoyHbmdwSsAA8GUhTUIBSbqXI7jQwv6Dmbdhk17tIrjb/pE
 rzq65h2up6QnXqaWOMuPYa6yqk//QlPbcB0GAcd+rT5S0I6r64O+9DpscQzCIcGU5BgVErjHpSS
 foPDZHR1t6+l9JBvA/hIvmhaQ3f0PGozMj0KV+hNHv5KziajwSv7LcBSJJs3NThcY2LlIgBk/nL
 eOi8T+H9W++h4qwm5+MWTc7xnHO5XA0SwPAUws1IlW8riXQjBq2wF+K4rhe3IL8vmPazxhZQ
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id
 5b1f17b1804b1-4bdcf8c0766mr364019365e9.13.1798554173800; 
 Tue, 29 Dec 2026 06:22:53 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm303734665e9.0.2026.12.29.06.22.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:22:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:22:44 +0100
Message-ID: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v8 0/6] package/python-pyside6: new package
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
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This series adds PySide6, the Python bindings of Qt6, and Shiboken6,
the generator that builds them. It also lets the Qt display of
python-matplotlib use PySide6 with Qt6.

Dylan Bespalko is the author of the first three patches.

Changes v7 -> v8, after the review by Thomas Petazzoni:
- python-pyside6 no longer needs OpenGL, and QtWidgets is optional.
  Only QtCore and QtGui are always built.
- The CPE variables are gone: NVD has no entry for these packages.
- The commit messages explain what the target part of Shiboken6 is
  for, and why there are two packages.
- The matplotlib test is split in two: one without Qt, one with Qt6.

The matplotlib tests also need this patch, which is not merged yet.
Without it, python-kiwisolver does not build on master:

  package/python-cppy: fix build without host-python-wheel
  https://patchwork.buildroot.org/project/buildroot/patch/20261229110800.2860196-1-angelo.compagnucci@gmail.com/

With it, these runtime tests pass:
- TestPythonPy3PySide6
- TestPythonPy3Matplotlib
- TestPythonPy3MatplotlibQt6, with Qt6 built without OpenGL

Angelo Compagnucci (3):
  package/python-matplotlib: support Qt6 display
  support/testing: add python-matplotlib runtime test
  support/testing: add python-matplotlib Qt6 runtime test

Dylan Bespalko (3):
  package/python-shiboken6: new package
  package/python-pyside6: new package
  support/testing: add python-pyside6 runtime test

 DEVELOPERS                                         |   5 +
 package/python-matplotlib/Config.in                |  17 ++-
 package/python-matplotlib/python-matplotlib.mk     |   6 +
 package/qt6/Config.in                              |   2 +
 package/qt6/python-pyside6/Config.in               |  25 ++++
 package/qt6/python-pyside6/python-pyside6.hash     |   9 ++
 package/qt6/python-pyside6/python-pyside6.mk       |  88 +++++++++++
 package/qt6/python-shiboken6/Config.in             |  11 ++
 package/qt6/python-shiboken6/python-shiboken6.hash |   9 ++
 package/qt6/python-shiboken6/python-shiboken6.mk   |  55 +++++++
 .../tests/package/sample_python_matplotlib.py      |  17 +++
 .../tests/package/sample_python_matplotlib_qt6.py  |  24 +++
 .../testing/tests/package/sample_python_pyside6.py | 165 +++++++++++++++++++++
 .../tests/package/test_python_matplotlib.py        |  72 +++++++++
 .../testing/tests/package/test_python_pyside6.py   |  63 ++++++++
 15 files changed, 563 insertions(+), 5 deletions(-)
 create mode 100644 package/qt6/python-pyside6/Config.in
 create mode 100644 package/qt6/python-pyside6/python-pyside6.hash
 create mode 100644 package/qt6/python-pyside6/python-pyside6.mk
 create mode 100644 package/qt6/python-shiboken6/Config.in
 create mode 100644 package/qt6/python-shiboken6/python-shiboken6.hash
 create mode 100644 package/qt6/python-shiboken6/python-shiboken6.mk
 create mode 100644 support/testing/tests/package/sample_python_matplotlib.py
 create mode 100644 support/testing/tests/package/sample_python_matplotlib_qt6.py
 create mode 100644 support/testing/tests/package/sample_python_pyside6.py
 create mode 100644 support/testing/tests/package/test_python_matplotlib.py
 create mode 100644 support/testing/tests/package/test_python_pyside6.py

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
