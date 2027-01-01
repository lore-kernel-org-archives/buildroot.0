Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1FF606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MdRhwmD2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xsc63oI6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B377480C17;
	Fri,  1 Jan 2027 18:06:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rePXybNv-6Vw; Fri,  1 Jan 2027 18:06:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B8CA380BE6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826771;
	b=Jv3hne53aFdN2EuCkiFjlWbNREfDpYLpTaSXd9k0O/oSDTA+TlN+Z3onYJPlIvyFQp1l
	 Qeu7wnCt2ZuQ2BTpoW+5lfgK2CN2SwJi9aD9Eu8uEluVCkha6CCkC9S/qgSOnoJkacdol
	 KMBKHYL1/aIjdTC0APk3Q5OfFiPDQSTyuyb2pl0fzTqXIjvAAzWPej3Zm7CIUCIEzxD7E
	 1cm6HgAEAFtaybbYO4xO/yNixV6Sv+97l9YwqaaDborKOK4v2MkxV7t2Xm8k4HTmF5DlE
	 fu2rY1v+8xEco2OeEq3ggcqk3FBdAEhTQoT9ucAUu/NsDbRQ+O9ntLyLEWXPl8WCqUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826771;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=slX/M8EqrcPJAdugY8urdumDIk/gxCrX51AnaV2mc0M=;
	b=aIEpXA3fqQIaRtzgU8EeFxuhZFlWE8vgMFGu576A8FJQ4qwqNWLONFBt0+WIDAXmrkHZ
	 oDkWrrUDZAg6271KOxf0a/mBn0vx0w+GN+cvH9DH8TJGr39ookXZ1y/FNg2Q5WKB2Sh39
	 dhcntc5Ac7mr+CpxZZi13AD/OSZk7bkP5FEvhYEuc6BfLQPP0cPGcLGEUZ6wonm9/CfDJ
	 yr3du/kdh8WkAG723ER/ELqFjJOhtdMRDtHrblaqpSKiQOuajSuS4MZolJ1eBoim1VmFz
	 Tnufnmp+zhk8QaT01RYVgEEfReKUX6OIad1qWNWPsvQJe8kgHW3lx8TSR4E9HuMUv6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826771;
	bh=slX/M8EqrcPJAdugY8urdumDIk/gxCrX51AnaV2mc0M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=MdRhwmD2qeLhfWgTYKgUCm3sL9gZeeN8eecd+DAoA2IfvE4QFqFW5VfoBFEG6Z8us
	 a4W8P3/9rAEXAXfZX5XQhMYMzRliPnD620sYmladgDu5s9dNyBypj2Uk96cz05JLI3
	 tRMxLkqQehVz0m+MlaQfJZZlVr/ukygRoCRdJczy+eCqA5LK8POnrAQ6euKDAEiDKu
	 CgjAdPVwlhgHCrWeiMrJCivtdbM81FwzFTtwwE3wMlgnbNq7MNynLk9+vPJ9izJOnL
	 ApYj2lP36E6EGG7+fTQUlIm0LD40tJBSZOkW9z+POk5cr2Y/kbEjuFWAzQZ3A4O7Jb
	 hOPYsPrVg32lA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8CA380BE6;
	Fri,  1 Jan 2027 18:06:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7480DD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5A56260727
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CaCnSf1nkVNL for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2256460606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Xsc63oI6
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2256460606
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:08 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso84920845e9.1
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826767; x=1799431567; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/VnxfEs1Iks+wMSjTPoG6dwKu04Q9zljSwrk8jX6mmM=;
 b=Xsc63oI6qD/oEI1vp87KRm1kG/Ek4Sdsv8PzGn5AvT7uKFRvoCwX1pNAlWYQ8jsMuX
 VT3LxkGPZ9iBL+zzjbgtz4pf00LXj8toW0WbtqQfykLq13Ocy9cdKWrUrDi/UGpno4+R
 g3mbawzkwZLGwyF7mvsImuRwvQNla8Z/FQx/r1C5KsSyiHtfclhAwnNiLFdQvZZyhPhw
 cBRUy+Lk/bHrNAiVZKkFOlw5+IYYTCjZmyWTA9PWWdT4q/iAeUaOKqWbxJUIX5VE3lNa
 pZBoYl1qywmJ4zZLkRUuTEoPya19uFoJXVGl3C7If39QQGs+L0qu3SlDaMN4ySbyBptk
 c1nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826767; x=1799431567;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/VnxfEs1Iks+wMSjTPoG6dwKu04Q9zljSwrk8jX6mmM=;
 b=CJRiy/9eoRlor6gVf7mHHRUFa4roqm1rPfkVHa/gUovmhJE9UCB/KolWewkrbPS/2/
 +8cEaCiAOnt+486/k/ap6nrWPevWLJGQB7Gt3/zQ6ihr285RthEdgFp0Evpw85M98xXH
 VjUYX9i/SqdcOSyZ70Pg+Vq/Oj9C5li9cmCv8caZPC8XcLssjk0tEkE05xN6UeGZe5od
 ciz0u9WzwN+SH3ns8mwpWTS4iC73IA2EBTqBu16+TSPSScuVauHZTMSHH2vCFV+jnnif
 +NRnaH32UoQS9oZdPkdhHHQk+0RIE3HujPxxJYnguaUrEGJCbAL97BBS3sRrdzdQVv2Q
 bTwA==
X-Gm-Message-State: AB4q+uEfl6q5tq1hJp4UGHiuNJyibE6W7cWM5wd8OjLfoMoysyP1SCjI
 GXD+zDqD7lUj4OQUdVEcC9I5Pf4IuAl3VG5/0lldgf6EjqobWFiwfUJ4C8cV2Q==
X-Gm-Gg: AZFdTZf9YTh3mILM9I6L5vGUqbFRutSjFtxccebq+Hnz2r17DsYJ7GfOChgislNDx+K
 a2PSGJFNsl176LYzt8trdgVQ+1r449qx21Ip5o6Nm9zy7CM/Q/CygcH9kxXSVi5YjY6TD9/gko1
 oikyzM7ICWA6cZPgjxbYXDUU3qcPsmkEG095W517VD9tV1OKntOT2jPmRm9ejI6S7JoX4wbUJQk
 6V+XunpcAxXquQ1jYBV01EzmmLRUCqwHAjzEFYulYvdwcOGsJZKYUq1fJV0jKqSsdBP2Buhan2m
 g9amrnCEsmrwK288Z5jN1nAcA0qMszgXyA0BiK9hFqKAJNv8vyZ9cRUlsgcXycLzC0Uhhpgsqnf
 yuhrA42ZBDEU9wuGcnmeURUEaeVWaHkWa0cUzPQc2355UcEbNkmXOyBMZUdDlisbcMmTh5mOhnI
 E4D7KjBR7MBukVmoqeD+0wVii8YM4M8V9pphiCcX+AhifMXQCTXO8aclgOWjjIGQAV4Qcvc2PDM
 sAsWE8UwP5b9+mWce2eoBLQyu1dS3aRQOf3t+DUVALkHkrKRSsMMQ0FBNi0ZjCEI+Gjr77620x2
 DLa5gAsm/F772aZk2ANL1LiszDrka47WGbqa9e+LS7j4mOlIBdreF0NU1qMz3ijiMTVbKIF2
X-Received: by 2002:a05:600c:1f94:b0:4bc:549a:d50 with SMTP id
 5b1f17b1804b1-4bdcf8c07b5mr522733525e9.17.1798826766747; 
 Fri, 01 Jan 2027 10:06:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:06 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:05:56 +0100
Message-ID: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/8] package/python-py4web: new package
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds py4web, the successor of web2py, with the packages it
needs.

It applies on top of v4 of the python-web2py series, which adds
python-rocket3 and bumps python-pydal to the version py4web needs:
https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-1-angelo.compagnucci@gmail.com/

The patches:

- python-portalocker: this is the patch from Vincent Cruz, updated to
  4.5.0. Version 4 builds with uv_build. The runtime test changed too:
  version 4 raises AlreadyLocked with another message.
- python-ombott, python-renoir, python-threadsafevariable,
  python-pluralize, python-pycryptodome and python-watchfiles: new
  packages.
- python-py4web: the package, with a runtime test.

The dashboard of py4web needs a password. "py4web setup" asks for it
on the terminal. The package writes it at build time instead, hashed,
from a configuration option. python-web2py does the same for its admin
password. The dashboard is off by default: with the password, it can
change the applications, and so run code on the target.

py4web imports Crypto, from python-pycryptodome. Buildroot already has
python-pycryptodomex, from the same project but installed as
Cryptodome. Since version 4.0.0, upstream releases only pycryptodome:
pycryptodomex stays on the 3.x branch, for security fixes only.

Angelo Compagnucci (7):
  package/python-ombott: new package
  package/python-renoir: new package
  package/python-threadsafevariable: new package
  package/python-pluralize: new package
  package/python-pycryptodome: new package
  package/python-watchfiles: new package
  package/python-py4web: new package

Vincent Cruz (1):
  package/python-portalocker: new package

 DEVELOPERS                                    | 11 +++
 package/Config.in                             |  8 ++
 package/python-ombott/Config.in               |  8 ++
 package/python-ombott/python-ombott.hash      |  5 ++
 package/python-ombott/python-ombott.mk        | 14 ++++
 package/python-pluralize/Config.in            |  8 ++
 .../python-pluralize/python-pluralize.hash    |  3 +
 package/python-pluralize/python-pluralize.mk  | 15 ++++
 package/python-portalocker/Config.in          |  6 ++
 .../python-portalocker.hash                   |  5 ++
 .../python-portalocker/python-portalocker.mk  | 16 ++++
 package/python-py4web/Config.in               | 65 ++++++++++++++++
 package/python-py4web/S51py4web               | 64 ++++++++++++++++
 package/python-py4web/py4web.service          | 12 +++
 package/python-py4web/python-py4web.hash      |  5 ++
 package/python-py4web/python-py4web.mk        | 75 +++++++++++++++++++
 package/python-pycryptodome/Config.in         |  7 ++
 .../python-pycryptodome.hash                  |  7 ++
 .../python-pycryptodome.mk                    | 24 ++++++
 package/python-renoir/Config.in               |  7 ++
 package/python-renoir/python-renoir.hash      |  5 ++
 package/python-renoir/python-renoir.mk        | 14 ++++
 package/python-threadsafevariable/Config.in   |  8 ++
 .../python-threadsafevariable.hash            |  3 +
 .../python-threadsafevariable.mk              | 15 ++++
 package/python-watchfiles/Config.in           |  9 +++
 .../python-watchfiles/python-watchfiles.hash  |  4 +
 .../python-watchfiles/python-watchfiles.mk    | 15 ++++
 .../package/sample_python_portalocker.py      | 51 +++++++++++++
 .../tests/package/test_python_portalocker.py  | 24 ++++++
 .../tests/package/test_python_py4web.py       | 74 ++++++++++++++++++
 31 files changed, 587 insertions(+)
 create mode 100644 package/python-ombott/Config.in
 create mode 100644 package/python-ombott/python-ombott.hash
 create mode 100644 package/python-ombott/python-ombott.mk
 create mode 100644 package/python-pluralize/Config.in
 create mode 100644 package/python-pluralize/python-pluralize.hash
 create mode 100644 package/python-pluralize/python-pluralize.mk
 create mode 100644 package/python-portalocker/Config.in
 create mode 100644 package/python-portalocker/python-portalocker.hash
 create mode 100644 package/python-portalocker/python-portalocker.mk
 create mode 100644 package/python-py4web/Config.in
 create mode 100644 package/python-py4web/S51py4web
 create mode 100644 package/python-py4web/py4web.service
 create mode 100644 package/python-py4web/python-py4web.hash
 create mode 100644 package/python-py4web/python-py4web.mk
 create mode 100644 package/python-pycryptodome/Config.in
 create mode 100644 package/python-pycryptodome/python-pycryptodome.hash
 create mode 100644 package/python-pycryptodome/python-pycryptodome.mk
 create mode 100644 package/python-renoir/Config.in
 create mode 100644 package/python-renoir/python-renoir.hash
 create mode 100644 package/python-renoir/python-renoir.mk
 create mode 100644 package/python-threadsafevariable/Config.in
 create mode 100644 package/python-threadsafevariable/python-threadsafevariable.hash
 create mode 100644 package/python-threadsafevariable/python-threadsafevariable.mk
 create mode 100644 package/python-watchfiles/Config.in
 create mode 100644 package/python-watchfiles/python-watchfiles.hash
 create mode 100644 package/python-watchfiles/python-watchfiles.mk
 create mode 100644 support/testing/tests/package/sample_python_portalocker.py
 create mode 100644 support/testing/tests/package/test_python_portalocker.py
 create mode 100644 support/testing/tests/package/test_python_py4web.py

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
