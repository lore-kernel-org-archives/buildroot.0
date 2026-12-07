Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B8A606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 14:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X8ZR8pcP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D78E480F5F;
	Mon,  7 Dec 2026 14:20:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EB318F9FDC7P; Mon,  7 Dec 2026 14:20:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BAE1280F48
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796653214;
	b=gLA+d0XhdYe8pz8hcMfFkrMlWVe1RsBWLTgZJPhrS6lvYlMMye0urCrCxLIADufWErj0
	 3YkeZEe1oy6D9XGBeBf7daVC6fzGGLceAXNBb8sVKrsIC3HxOaDf9/g945nCf0Cdwh812
	 ZOnvy6eV3ZGkmDXTDtjJggNE5lpqk3/LkqQnnduEx5cqcsRm5DOz7T8IPNo5xHEkBCKKJ
	 maMoMgwEx6LE198CJEPgsBnXKsD0m7Yi3eOWngH+BZnY1Qnfm4deWmF8sDUZQeuaDSFEB
	 feyiIRuel4QabbM6nKWeDMCQxOuyJnoAF045hMN3Evw5b9tw0XWXo2XukiL/zCtt8LA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=thf1CzmwSu6sSK/xa/ZpeaDtXuUKIUTjO6KN8kn6cAo=;
	b=PnJmcDRiLK54XCpxcpDQl6/xniKwsix4Pg19wz0Msnz9SyKIeS4erCZA6TbZLu4SNy/U
	 INKxwRv69L27JTDCvkv39do5kA2gQkAXZ9GVbW798UFQm1HHjpw5TDu5HvBXt6uFJQkro
	 9BKPIRI83wcUXnmxtDO7/jx5bu8/kUUA50G4q/Tut2t9oRTflWWlDAe10Ukm/3ZAZs8c8
	 1mSo3YmqOLgd9oN9dOoBiKo3l7ygkjCA5pLLcGQOUwoeZR7l0hURCOiPpfBlz0RQtowqP
	 DRc0bJW/d0mvO+n2DOVWN4rw+m+OdEhyFfQm2cj7LdOxfB/PoMiLruybPBTzBDVwP7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796653214;
	bh=thf1CzmwSu6sSK/xa/ZpeaDtXuUKIUTjO6KN8kn6cAo=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=X8ZR8pcPxe0Iux+eOYqlC/r+wRy+23fLl4e/kd/I1xzIIVt4IW/MNbitcxGKxExDh
	 aOiKdPCUuZrpO5r4deh1PVlJ/lwHPq1CFSJzjvX4WR9ytQq9ymgr1R82bVcbx+gVLT
	 1hUpldV05KPI33Sk0qDc4GbvlOlUdRWLl/P1OSOE9L/LqiDN/gT0DrVFIA5rAEHBpP
	 lUQYDs2x5TASsAlH0385XfvetK530XgOCHFBPByZMBztrB4VP05pAKgSz+AkFEisjA
	 cpcx4m1kAF32EV4WNdqLqvgoTlJjhwWBVn/Zsm1kHIRAa9u988WzeBbcDRi9oApvQi
	 u/ONhAAH8wJeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAE1280F48;
	Mon,  7 Dec 2026 14:20:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 136972A8
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:20:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 04BEE605FA
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ivFwYpjCI0-l for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 14:20:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 168A5606F2
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=thomas.perale@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 168A5606F2
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:20:10 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so2014601f8f.2
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 06:20:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653209; x=1797258009;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IoJIOW32Yb0nO1j2K+GkaKtSZKhJRbMkgKZ2AnT+kt0=;
 b=pJpDyr6ttoNj3/K0y3/orucyPM4JKHebt3NU9YR6P6eT9aTuLJQwmwIMAkKDMK3ozT
 afsO1mJpFJ8/iuVGZ3p4Z7GOdRtdeV8ldSraDnYXTt1AxoRf8KZnOTmtjNPB7Q6/UvBY
 gDePpjKafkJP0kLOMAoveCt/Q3DS1+hbdGweGY/QzgnBA0UgFgd4MZ5eYvJYOJ2f1L4z
 svMkQ7AWMBY+1/bzr5xDbKcM6Aa6j9qjwLgbiogseubwidf88OvfPcBLS994AnQXo91q
 bj7ksKykZmoHLjGO7r+1v1P+S7cRlLMzbJ/+awNYlOt+nU4HnyIb8RkSWqIWeHatCK4h
 Upbg==
X-Gm-Message-State: AB4q+uFiiI+x9RrO1DVtCoSY/CGo3ST2NclyN6FYyo4dPf3MiZyLZOrM
 RZHjcKrn6GHhb9PuFHmFXJ4qXXXjZU1A9eYI25qeUU7JxCrJmOBSemFCdN2drMIWJR5NqXXiiPp
 MEHyP
X-Gm-Gg: AZFdTZfMzDcbxOFLlqzRjllbYOeOIR/JpxWKgf7/937hswyWEhY/Lq8jvG7mhzYtSKT
 QqSLDikmyKP2sS7Hltp8uG4CF2ksIbwBleaJ6tnSCm6IK+gVbTaez5rBAldtjP3e566ppwapUoa
 QQvhRgQKFvChmsV5cZ7BOP0gValQFO7sdKX46EDLwB1zi236+SyGut4iIkNs0AoaG4KZpPZB4/w
 V+GbT5OJtkxu+W3Jt1/LQaTrOe2wwg92N2W4o+G2EI15gZ9I09BAHiY4gGYZgimI4guLF/N7SJE
 uCNX/BuXa7iaIM9WOzKemXwV2oEqt+RiNOqeMHE6dqHtiiOdipnHxY6+rOUwZADnvKKxKHMsEs0
 FZ634rsl2evyWMTchVFOz8DCCzKWzKwK2+nAn4zhr5OMBkp7RhWxMDCSICrleSr40gYOTdJK7iS
 H68KsXlZEEYBnBTeQwtaHpTo4r5LUU8domXSlyCuwSkjqdXB+uKpzR+kQvlszXJD2ho6BnKmq6+
 rEMb8CcVZkWuyJJXfQT3VxQ+AT8nCO5RX6R65THi5atoyDsx3YLJkTOTTOnRgiIuCrDV3j1hGLr
 lMx81xVicd0OtWaC4TvuQfGSJuLhokOo+1UsYXZdtVhh
X-Received: by 2002:a05:6000:2889:b0:493:8c32:94 with SMTP id
 ffacd0b85a97d-4d1e9c15799mr20336002f8f.38.1796653208684; 
 Mon, 07 Dec 2026 06:20:08 -0800 (PST)
Received: from arch ([79.132.229.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ac3sm23188388f8f.13.2026.12.07.06.20.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:20:08 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 15:20:07 +0100
Message-ID: <20261207142007.141014-1-thomas.perale@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/python-semver: backport
 CVE-2026-140095 fix
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Perale via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Perale <thomas.perale@mind.be>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- CVE-2026-140095: python-semver is a Python package for working with
  Semantic Versioning. Prior to 3.1.3, semver.Version.parse accepted an
  arbitrarily long alphabetic BUILD_IDENTIFIER and bump_build passed it
  through _increment_string to Version._LAST_NUMBER in
  src/semver/version.py. The expression contained ambiguous repeated
  non-digit quantifiers around a required digit run, causing
  super-quadratic backtracking when no digit was present and allowing an
  attacker-controlled valid version string to monopolize the Python
  process and deny service.

For more information, see:

- https://nvd.nist.gov/vuln/detail/cve-2026-140095

The backport is based on Debian backport:
https://sources.debian.org/src/python-semver/3.0.2-3/debian/patches/CVE-2026-140095_limit_version_length_fix_ReDoS.patch

(alternative to commit f4bf664152a1de54bab862bd68f382363c46bc0c)
Signed-off-by: Thomas Perale <thomas.perale@mind.be>
---
 .../python-semver/0001-CVE-2026-140095.patch  | 122 ++++++++++++++++++
 package/python-semver/python-semver.mk        |   3 +
 2 files changed, 125 insertions(+)
 create mode 100644 package/python-semver/0001-CVE-2026-140095.patch

diff --git a/package/python-semver/0001-CVE-2026-140095.patch b/package/python-semver/0001-CVE-2026-140095.patch
new file mode 100644
index 0000000000..b686f6cb88
--- /dev/null
+++ b/package/python-semver/0001-CVE-2026-140095.patch
@@ -0,0 +1,122 @@
+From fbf1e8f21c050256579de9199e53b6807e49014a Mon Sep 17 00:00:00 2001
+From: Tom Schraitle <tomschr@users.noreply.github.com>
+Date: Thu, 26 Nov 2026 10:10:53 +0100
+Subject: [PATCH] Merge commit from fork
+
+Add a 50-character MAX_LENGTH limit to parsing and direct
+construction. Reject oversized inputs before expensive conversions and
+validate the combined length, including metadata and separators.
+
+Replace the ambiguous _LAST_NUMBER regex with linear digit-run matching,
+preserving existing increment behavior.
+
+Security advisory: https://github.com/python-semver/python-semver/security/advisories/GHSA-3qgw-g8j9-rcg4
+
+---
+CVE: CVE-2026-140095
+Upstream: https://github.com/python-semver/python-semver/commit/fbf1e8f21c050256579de9199e53b6807e49014a
+[thomas: 
+  - drop tests
+  - backport based on Debian patch https://sources.debian.org/src/python-semver/3.0.2-3/debian/patches/CVE-2026-140095_limit_version_length_fix_ReDoS.patch
+]
+Signed-off-by: Thomas Perale <thomas.perale@mind.be>
+---
+ src/semver/version.py |   49 +++++++++++++++++++++++++++++++++++++++++++++----
+ 1 file changed, 45 insertions(+), 4 deletions(-)
+
+diff --git a/src/semver/version.py b/src/semver/version.py
+index 0ff5b9f..4e982ee 100644
+--- a/src/semver/version.py
++++ b/src/semver/version.py
+@@ -77,8 +77,11 @@ class Version:
+     #: The names of the different parts of a version
+     NAMES: ClassVar[Tuple[str, ...]] = tuple([item[1:] for item in __slots__])
+ 
++    #: Maximum number of characters allowed in a version string
++    MAX_LENGTH: ClassVar[int] = 50
++
+     #: Regex for number in a prerelease
+-    _LAST_NUMBER: ClassVar[Pattern[str]] = re.compile(r"(?:[^\d]*(\d+)[^\d]*)+")
++    _LAST_NUMBER: ClassVar[Pattern[str]] = re.compile(r"(\d+)")
+     #: Regex template for a semver version
+     _REGEX_TEMPLATE: ClassVar[
+         str
+@@ -122,20 +125,51 @@ class Version:
+         prerelease: Optional[Union[String, int]] = None,
+         build: Optional[Union[String, int]] = None,
+     ):
++        length_error = (
++            f"Version string exceeds maximum length of {self.MAX_LENGTH} characters"
++        )
++        # Reject integers with more than MAX_LENGTH decimal digits without
++        # converting them to strings; the combined length is checked below.
++        numeric_limit = 10 ** self.MAX_LENGTH
++        # Check built-in inputs before int()/str() can perform costly conversions.
++        for value in (major, minor, patch, prerelease, build):
++            if isinstance(value, (str, bytes)) and len(value) > self.MAX_LENGTH:
++                raise ValueError(length_error)
++            if isinstance(value, int) and (
++                value >= numeric_limit or value <= -numeric_limit
++            ):
++                raise ValueError(length_error)
++
+         # Build a dictionary of the arguments except prerelease and build
+         version_parts = {"major": int(major), "minor": int(minor), "patch": int(patch)}
+ 
++        # Custom __int__ methods can return huge integers, so check the converted
++        # values too before rendering them for the combined-length calculation.
+         for name, value in version_parts.items():
+             if value < 0:
+                 raise ValueError(
+                     "{!r} is negative. A version can only be positive.".format(name)
+                 )
++            if value >= numeric_limit:
++                raise ValueError(length_error)
++
++        prerelease = None if prerelease is None else str(prerelease)
++        build = None if build is None else str(build)
++        # Individually bounded parts can still exceed the total limit together.
++        # Count both dots and, for nonempty metadata, its '-' or '+' separator.
++        # Avoid str(self): subclasses may override it, and fields are not yet set.
++        length = sum(len(str(value)) for value in version_parts.values()) + 2
++        for identifier in (prerelease, build):
++            if identifier:
++                length += len(identifier) + 1
++        if length > self.MAX_LENGTH:
++            raise ValueError(length_error)
+ 
+         self._major = version_parts["major"]
+         self._minor = version_parts["minor"]
+         self._patch = version_parts["patch"]
+-        self._prerelease = None if prerelease is None else str(prerelease)
+-        self._build = None if build is None else str(build)
++        self._prerelease = prerelease
++        self._build = build
+ 
+     @classmethod
+     def _nat_cmp(cls, a: Optional[str], b: Optional[str]) -> int:
+@@ -256,7 +290,9 @@ class Version:
+         Source:
+         http://code.activestate.com/recipes/442460-increment-numbers-in-a-string/#c1
+         """
+-        match = Version._LAST_NUMBER.search(string)
++        match = None
++        for candidate in Version._LAST_NUMBER.finditer(string):
++            match = candidate
+         if match:
+             next_ = str(int(match.group(1)) + 1)
+             start, end = match.span(1)
+@@ -636,6 +672,11 @@ prerelease='pre.2', build='build.4')
+         elif not isinstance(version, String.__args__):  # type: ignore
+             raise TypeError("not expecting type '%s'" % type(version))
+ 
++        if len(version) > cls.MAX_LENGTH:
++            raise ValueError(
++                f"Version string exceeds maximum length of {cls.MAX_LENGTH} characters"
++            )
++
+         if optional_minor_and_patch:
+             match = cls._REGEX_OPTIONAL_MINOR_AND_PATCH.match(version)
+         else:
+-- 
+2.53.0
diff --git a/package/python-semver/python-semver.mk b/package/python-semver/python-semver.mk
index 3e4b167848..b039ad61ab 100644
--- a/package/python-semver/python-semver.mk
+++ b/package/python-semver/python-semver.mk
@@ -13,5 +13,8 @@ PYTHON_SEMVER_LICENSE_FILES = LICENSE.txt
 PYTHON_SEMVER_DEPENDENCIES = host-python-setuptools-scm
 HOST_PYTHON_SEMVER_DEPENDENCIES = host-python-setuptools-scm
 
+# 0001-CVE-2026-140095.patch
+PYTHON_SEMVER_IGNORE_CVES += CVE-2026-140095
+
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
