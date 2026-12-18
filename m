Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F01606A32E
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 07:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X57bbskU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9525140D71;
	Fri, 18 Dec 2026 07:25:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ne4Dt2fLJQk4; Fri, 18 Dec 2026 07:25:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8684741002
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797578728;
	b=UJTDv7ILA4k+VwlHvNYCO5dqcr7t0z3C38AEuiMaCRYSyGqZQhmRsMQ/ZuEM0QZ7rbEN
	 MdpMdhaVFj41LLyMJvUMvHV24biuuBDSgHlq5wRXHkMH+EV6mn/mp6xAy2dJZeJb6SSMm
	 R+dmI9ZHS0pw71LEbwLZpicgMepq6sJS15mX9CgY6X946t34a8EziXlgGrcwnIOtFftJV
	 StWS1P5PjyDBrbv7rNCFRHWKKF+DRE2VBpgI4UodE4ZabHGJehrM1NU/FMUAHjACDVxrC
	 e0S8E3sJwvtK/r6w2b+IWDLE+fAkTaZ0BUCk+cPRp8h9xeK5EvBgxXsVxFqcIRBtgtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797578728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zatBYPzqki5G5CCnSIdsiWprasNrxtDp68I0tBx2sew=;
	b=kOSv9tLHz+8C0fb1dAequ2TUNTgVvmCwxeKseTH3jeIlwbU2czS/7MjugllLwtNUpOYh
	 8GzLpTtSUJuptVH5u0a/i7lOaw4MQe5gr9TZ65lznQavk0zeLHrVnGp+pLTRPQV3U3N1Q
	 YVDrHAgU0LPho8ZeSAzc8thib6kQd2gwOKroxkEJDwR6cBEccxVz9q62BpwFf5mXiNxzw
	 o1fsdc9/Nzd5LlgmsCxJbhKjFuDmuyXs0jN8orYU06W7fIjDEqYqU5nH3MFrWeCA9z7nz
	 PDUr8QkDREEOuyQaHTWBUNQwNkZ2jZmJT/nUIo1tgIv3yekxXQXrl8wZdIoPfSL37Qg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797578728;
	bh=zatBYPzqki5G5CCnSIdsiWprasNrxtDp68I0tBx2sew=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=X57bbskUTjsBTr63S1+HUIDIkLuVOhdD4TfZ2k78yW6MceaoizJ+Exo4sBnUNhovR
	 Zd7Wj/yVPTY8r/tHE83J1arj9id0dsIAALLE8Oj0+POgzydb06+40hSn2ZhBu65q4Q
	 oLcuyF+XXwateGQYwrn5odzy8tm6eGvtMplzNfGz1+CjwptuXzINj5gAVVAPWGOKK7
	 WCOIH58c9IoyHJc3Ien9N3EhOfdRcj7ZDkkAAV5aQAWJ44taYUyVyEiw9NdAkHOO+d
	 DNRSUuSNQfdiNuy2jpcZRSXeWmqOMNglKHHSHJ7zV9/OEq3Y534orZuPs+qngvAgp5
	 yla5/l7q5GnJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8684741002;
	Fri, 18 Dec 2026 07:25:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ADF0A1BF
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 07:25:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 91D5C41002
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 07:25:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iGen_U8IPfXf for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 07:25:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4892D40D71
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::534; helo=mail-ed1-x534.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4892D40D71
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 07:25:25 +0000 (UTC)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so1788819a12.0
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:25:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797578724; x=1798183524;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iMWUN3bWtK319g35jD+mkgAGbLKIJl4eVlqX4TBrVeE=;
 b=Y5yczps3VT2cNTTCSilkvC7lEW16IXkwp3CyVkfl9nwGx7recM8qrMsMIRVB0K6OdN
 5n3pip+vZwIz4oFjw8q8yBiC8cwdr8jG8JZGbWatk1OwCih41sHoeQ69llZ6Y8dULBYI
 5Ag0hLjx8MvANq6YC94o2av0bbMJVjjhh5x2hNzRq+DsbcObCdGRZg5VvmKBDoSrEvZR
 fueRR3G1xFqe+RwxdmEzvNvSblD3UJh6XtU0RjCRuQazYfINNRdQADkLsPv8UXV2fJ1l
 Rq+OxV3+5HZLj2kPmwqrPM63YM8DSlj3l/IUZ347nyAhsJCuahgj54FCbG3/IaqHEdSc
 PO2A==
X-Gm-Message-State: AB4q+uFpGJPztCRbcGkbo5iw8RFr96bWUNKbgVlGxEMuUoqshfBJa5zZ
 fLOP3ubOxA4OGe8nMa8ziFzSGcCgWelrHnKp+0g9SvbAw+XnqE3Zdp8/e3Xubw==
X-Gm-Gg: AZFdTZeqUhw+So+rvyGmcikm7G4I+7CC5W/QsT8PeCJPzvBgyuLPzTTzzepCa+btQ7b
 tC7QrACJ8T9gAlctR9GYSdezUwYYdYOHti3gKbsN2YuzdJCoZlnuAE+9hVV4qW+/GSGu5GNGfLD
 FkYckEF4jeWLpXma07VShd/VmuePsDFOei2DJp4Uo0bsQ/RtC2J+pISinC4JvKfT3hqVq4Uchjb
 5Vkegwbg1pOrFYq1oImmjdKjRvJ3NAGXgmdv/GJSN1khwQMsKnGQh83HFEyNd+oMewdOE7JstSr
 z+kmoaV9xKJkxQBT+GBRbLdotmtbeRX35kJKkLALGGa4ki7UO61U8e8Ysb8Q7B/C3r4ozUw7y19
 PxavYhSZGNe1TTYEYH1DyYl7Oobm4ul0iFUjtYAN+f1HBOReyIGdL2NB9Xu/ogF6XQqyotYSupH
 GR3mrAp+XmV5zHgFX3DdZ5nLRE1GPvHTFOAVRg9TVa08LQYC0xI+34Ysrxh9KJ4zuwnWWyEIY0q
 Au90pzWmhByPRk+8Z1wjNfmwsG5puMNe25/OcCvG5DK5tHZnt8t4iB72EjlxqrWG0gX/M/chtRQ
 VIox1bKhHE3sVi22K8K/gGN0dN4OdWPIs3EnTG9gWrCdIaLVLY1WhvaPXd3i0LHZVGwintprChE
 2ubxzAQAtsbdmpLJT0rf6mkG22sXuqrl3HtJCoGQgHVPhTO0kkW4x
X-Received: by 2002:a05:6402:42ca:b0:6c2:3411:bd67 with SMTP id
 4fb4d7f45d1cf-6cb35d41ae7mr2814131a12.41.1797578723682; 
 Thu, 17 Dec 2026 23:25:23 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805650e7asm3643733a12.7.2026.12.17.23.25.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:25:22 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 08:25:22 +0100
Message-Id: <20261218072522.1829738-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-httplib2: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

httplib2 lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch, submitted upstream, that drops wheel from these
requirements, as setuptools >= 70.1 doesn't need it. This fixes both
the target and the host variant, which are built with the host Python
interpreter.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/4d461ca181f6b27af46d723f386682c037d1a1e0

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 .../0001-build-do-not-require-wheel.patch     | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/python-httplib2/0001-build-do-not-require-wheel.patch

diff --git a/package/python-httplib2/0001-build-do-not-require-wheel.patch b/package/python-httplib2/0001-build-do-not-require-wheel.patch
new file mode 100644
index 0000000000..890ab6b6d2
--- /dev/null
+++ b/package/python-httplib2/0001-build-do-not-require-wheel.patch
@@ -0,0 +1,40 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Thu, 17 Dec 2026 23:32:12 +0100
+Subject: [PATCH] build: do not require wheel
+
+setuptools >= 70.1 no longer needs the wheel package to build wheels,
+and older versions request it on their own through
+get_requires_for_build_wheel() when it is needed, so listing it in the
+build-system requirements is unnecessary.
+
+With wheel listed, builds without build isolation, e.g. by distributions
+such as Buildroot that provide the build dependencies themselves, fail
+unless wheel happens to be installed:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+https://setuptools.pypa.io/en/latest/history.html#v70-1-0
+https://autobuild.buildroot.org/results/4d461ca181f6b27af46d723f386682c037d1a1e0
+
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/httplib2/httplib2/pull/291
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 72ad3ea..bfba43c 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools >= 40.8.0", "wheel"]
++requires = ["setuptools >= 40.8.0"]
+ build-backend = "setuptools.build_meta"
+ 
+ [tool.black]
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
