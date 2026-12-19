Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAE7606A333
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XGLFDvR7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Af6eLaQV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1501060679;
	Sat, 19 Dec 2026 14:53:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6hxTgyAwYBC5; Sat, 19 Dec 2026 14:53:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4EC1D60643
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691992;
	b=ZKUiH5Sug/BQZhNfpQKAltRuOpCv+/9K1WSHgIRTb6d/QVnNqJSfCaS/fcHg3KHByiU5
	 YnWXRJCC5vndOI8hb26Y//1TYO8i426PCFpHEs27fv6Rs/OBzJwjtv2ipAogI91FybU6w
	 BkqmQl9EKvF3eu+l4Ji4stOJEw4rY42O7ZC9JvjwJuGDShvWrA83kywLQkvJA/yUvE9qy
	 X/wE4znEF6o2CYwkiSLOWIbM2e4hOcuxUC3b9fv2ClCLxcolMGgiYcImtwJoTql4HO4nr
	 pOpQsfQhNLwUk9h4hHhFGsicZOR2BrLJS8wQ+5C8a8ka0yEW4GHXuPACcAx+Yndd+iA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m7c91V9mhJiDyBhcIZKMhb1ndoTKpYpVnfiYSwCoy8s=;
	b=IoePBh8VahCBFHnFzkc2CN8FsZy13tCKVC/7/DZ6gwJU0XI0/9x7cIdJOjnFOoB91vfk
	 caeTAEGYR0QsYGxGvx4BWNl6u6pLWQJgMh7Bhh2ZcYqOv14JGx7xQPhfj+tQNcOdCxTfG
	 jIgwnnwxHka1oH7L6zl3KaxoISYBgOHQ66ykMwe5zAL17wYkHgnzENjGVXJC96EgEynJW
	 ojjUnU0/RWDhu564fW8ph7tnV6UciOuBMP+1hI55nwIVRvfkLC465jIZlAfEvWCYRy/pT
	 bX0iUjqSoBBQHFfOXZZX5nc/ewG2RScN7sBt7XxVvZwrn75DLrwcrBhTA0fO9MwHGug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797691992;
	bh=m7c91V9mhJiDyBhcIZKMhb1ndoTKpYpVnfiYSwCoy8s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=XGLFDvR78DuTMndo0mI1yKFC4pF0Tv+wHlfha2r1of2voaV3bT2jBAZUDtdkMx9EV
	 gUQb6ecO6JkosAw54rIY7XFja20Fn/gsZIpERVC4DlD0PV6OwZgfQoyn7hgsZ67F4M
	 ti0thT2KMFIi1E2CSpJeZQJ9WET3hYShyJbbmR+Bl4kz3xlCLa5ojINK7elfsQ+4xQ
	 Lk7GdZ1BYtc2kqRWEijiwhnD/BvHi53L95u3zeHp1Ue1aQwbDAht6Xv1Ifoz0opMnw
	 GYuoLMSj7NTXqqLmXQ2WuOztjm5fuk+dsWTDhRAyCOkoeqvXYxQZ9rtntp1Nsreq4h
	 sBzYYsnM9rkAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EC1D60643;
	Sat, 19 Dec 2026 14:53:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A747C6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 40409821D5
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CM7mHfO9L4E2 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:53:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C32B3821D0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=andrea.ricchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=Af6eLaQV
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C32B3821D0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:09 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so21745405e9.0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 06:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797691987; x=1798296787;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=u1pXPunk0c3WAm2VJiJrD0/ryuVET/Fd5yBgcTBm3Wc=;
 b=Af6eLaQVbrLe6s2NxhbHZ9ISkOtcBikKwbSM/ml1AjFcPrzNfxD1B+3vxkEEAqbyAq
 yOtoTKJVxyl1Ov82pG2HY62RbnLPd3cGYpxI4xmYSUNtbfU+G345dynNwn2C86q66jnk
 LuNymwWBbgIPigdRMkOquFR0oa1XCiM6I3W0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691987; x=1798296787;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u1pXPunk0c3WAm2VJiJrD0/ryuVET/Fd5yBgcTBm3Wc=;
 b=GKGpizNmgWkKIlnw5GpiBUWieiqQa9mLCWuTP1ew0dbjajv8DQXizUyjNJddvf7uYz
 DVPcPHGDbS1revHC75C2+STVzAA/cDTev46nDiCKlf7ZRztRurG5oObSaHjvrW8rEZkd
 VdKIKH/0eDRxzrmulXa8McqjSQx9U6MWXrul+orGQuKIr2OlEF6Z59YDH4sXTWVImDlR
 ZyfhKOPX4RT++YbSFA3GKg+hsBz8Oo+uJRUu37lrpx2ejOskBYvMRZy42Ll2BZ6k/MCQ
 XHFnSFcnkHls/xoJNUCKJjlkx4wT03HoCS7dA8WlSfeESK/f51mDkDRo0csiOBqyt1Im
 PiLA==
X-Gm-Message-State: AB4q+uEFl2+Yf/z/pA7hAR8FrR7GCnb2Xz/tGn8pc/E3VSdi1JKLZ80b
 YOXo0ne93QdHymA4ynhAqD3Zhu0vLK6RQ5maFnRd8bKt2Qe1wGH+1Nz1Hi9EFY4Wsm0/5xaN53S
 8ez6itEtWeQ==
X-Gm-Gg: AZFdTZfIxsITDehOYHleh66aGYacePZePeIJXTBaLquqs+9KD0qIuhRq/LMEoSDUupg
 0n+0FOiIZIQeexNYNmX4HPYU0iWrfxa2BXhfmlWT2fTCvD21J8ekC0IR2O4SIlQLAFb2kUtvxEg
 HF9sq9QSVNmAABirsOBnRuDsyawySH6P+Fs+oeOEJStUVw7QKulQ+7SQ/Z1XHOI6vxJJHXMeoAD
 jnG/7fzNiUdsIhX2AiKdTGX9+BQQE2l8uqVjK/+SB7I/FP7ZW8eASvJ+pLc2ZXWNejRygZFd9Rv
 bJtWqf9n4CrfZBlLgLF4bqNgQRT6bOl4fOPgEf+w92RoutGx5JiYmLnBJoq9IdXnFMhTIu/FWqx
 JUs+A46J0qNBEUDMRtZpuO0CIeCt477HFb+42lW70GJVhDT39DfYA9rA+1JO4NsHOWBUKcpF0+H
 BISZFaFeydP2i5ya83/JKRroI2T3j0hjw9GynFftq/Vfw95vjFzoB3ZkWPLBDYgDcsy9XiyRC76
 QnAGO6+c8LG4JAHejz1Ool2O4TeY+s1flsd6S1t/ySyYSdcq92KJ0pbHcCsNJ9z4miTWQWR53cN
 HLQqDx/zMV9MiF5bLakUzchnr3e5uT6j6SCpI+UAh+X2F3RmzG84yZa5z5B7y7Ooxoxf7jpUSEY
 uqqmza7wNvNStt6CmKDVP3Wks+PwVriCsJvN5OXQjvn75kj7x4m4+yZtBjtBeGV0UO8AWfv9dkg
 pChQsDjm6aJTv+L3vo9dL75wefkXnSZY4gPrAILpclbRiTu+iDAukeWs1PclLfDGWryNt/UqBLl
 t1mJYl2bV+87+XUtt+wz0sZX4euSIagIi2eW39nsrtkLinNS9rwvA==
X-Received: by 2002:a05:600c:8597:b0:4bd:a2ff:c0c6 with SMTP id
 5b1f17b1804b1-4bdb2579b45mr24590735e9.32.1797691987371; 
 Sat, 19 Dec 2026 06:53:07 -0800 (PST)
Received: from rcc-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-43-46-128.retail.telecomitalia.it. [79.43.46.128])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46fbcbdsm55000305e9.4.2026.12.19.06.53.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:53:06 -0800 (PST)
From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 15:53:04 +0100
Message-ID: <20261219145304.186538-1-andrea.ricchi@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-shellingham: drop
 host-python-wheel dependency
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
 Andrea Ricchi <andrea.ricchi@amarulasolutions.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>, Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit f0891ecc86ef ("package/python-shellingham: add dependency on
host-python-wheel") fixed the build by depending on host-python-wheel,
after commit 13b242fdaf77 ("package/python-setuptools: remove obsolete
wheel dependency") stopped pulling it in.

shellingham does not use wheel, though. It only lists it in the
build-system requirements of its pyproject.toml, which are checked
because the build runs without isolation, and setuptools >= 70.1
builds wheels on its own. The dependency therefore builds
host-python-wheel just to satisfy that check.

Add a patch, submitted upstream, that drops wheel from these
requirements, and remove the dependency from both the target and the
host variant, as done for other packages.

Suggested-by: Marcus Hoffmann <buildroot@bubu1.eu>
Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
---
 ...01-Do-not-require-wheel-for-building.patch | 28 +++++++++++++++++++
 .../python-shellingham/python-shellingham.mk  |  2 --
 2 files changed, 28 insertions(+), 2 deletions(-)
 create mode 100644 package/python-shellingham/0001-Do-not-require-wheel-for-building.patch

diff --git a/package/python-shellingham/0001-Do-not-require-wheel-for-building.patch b/package/python-shellingham/0001-Do-not-require-wheel-for-building.patch
new file mode 100644
index 0000000000..1dab0f8cbe
--- /dev/null
+++ b/package/python-shellingham/0001-Do-not-require-wheel-for-building.patch
@@ -0,0 +1,28 @@
+From 333eba7476272c3b6aa9da07cc8e2d0ff3a0ccf6 Mon Sep 17 00:00:00 2001
+From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
+Date: Sat, 19 Dec 2026 15:43:46 +0100
+Subject: [PATCH] Do not require wheel for building
+
+setuptools >= 70.1 builds wheels without the wheel package, and older
+versions request it themselves through get_requires_for_build_wheel().
+Listing it in the build-system requirements only makes builds without
+build isolation, as done by distributions, fail when wheel is not
+installed.
+
+Upstream: https://github.com/sarugaku/shellingham/pull/107
+Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index f195ab1..e18e76f 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools", "wheel"]
++requires = ["setuptools"]
+ 
+ [tool.black]
+ line-length = 79
diff --git a/package/python-shellingham/python-shellingham.mk b/package/python-shellingham/python-shellingham.mk
index 6617f4f4f7..7253774dc3 100644
--- a/package/python-shellingham/python-shellingham.mk
+++ b/package/python-shellingham/python-shellingham.mk
@@ -10,8 +10,6 @@ PYTHON_SHELLINGHAM_SITE = https://files.pythonhosted.org/packages/58/15/8b3609fd
 PYTHON_SHELLINGHAM_SETUP_TYPE = setuptools
 PYTHON_SHELLINGHAM_LICENSE = ISC
 PYTHON_SHELLINGHAM_LICENSE_FILES = LICENSE
-PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
-HOST_PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
