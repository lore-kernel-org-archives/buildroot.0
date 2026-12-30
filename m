Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E59F606A335
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 08:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rg1mWwsr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D41CC807E2;
	Wed, 30 Dec 2026 08:33:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g7GWXqIcl7kV; Wed, 30 Dec 2026 08:33:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D6B5C8085A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798619609;
	b=K7qA252oiGLJyu81QaLvyQQJwzHjRMqpZpMlCFNLTb92/sLSVx+AGRBCK30X7jo3VP3T
	 li5jeO/IZ53U69xrctsw0rhJvJtnOUeFY069jEJcXMsWn2NjUw3EDDJmPx8GzX20d6Yid
	 1jkYDPWAiJDKgfTe4kFYE0Jm6QMWb1xrJJ0Y3iPcqVwKgRoeEfkTXk6kVIikOgewZoRUg
	 RWYtZT7/SOyMUR2iI+XRmhjy8D9yttTc/rgGPYBv/eUOCORj0N/ZoNlqf+IrnWWANZ5wT
	 HCeq4kuw6eMB/mVzvRkxZrgUztzyZW2XOlcNcHYcXg6BbQSfvmiqzHGsddOpk9Rr18g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619609;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=gUsui3O5M8o9WdTk04maEaRloY1K9Q9bl1Qj8Ue+B6M=;
	b=WHsT1oeBhMH65sRq3XQd0GgxJcvxZSdfK1G+CkAwERshDnuUfdf5L6GH/D2ABz0pv3dW
	 6pWHuS/k7fSQW0z6ia0vtniMCDPhLRJSSdH7eyWj3zct5n5czJMDS1uOodbK4GhG3AtUN
	 f8nHR5lqtTIg7hyGIXfsgtCaFF1/ATF+k+/OQWGYiX58a6iqd62LPTLZ57VvThHomGo6s
	 Goq5e/bWsL8zQoCzW+bLvEx6boXXtqBZ91Ll4KVl8W3x+JAKkOUYk4e47dVbtk0G4rec2
	 IcIIqgxaD1auSIp5ABlK4r6UyWl4OJFcQAvNvoLMEcXVYk8gm4VgSG6zEI3b/jqwzTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798619608;
	bh=gUsui3O5M8o9WdTk04maEaRloY1K9Q9bl1Qj8Ue+B6M=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=rg1mWwsrGVE4Urr1xNOxoTRO+V012WkCitAljwkQB5QnW46uU8dV8oDP5XrkIYZmU
	 EhdB6b5qUl57kV5OmmcqAgxBZjljZD9q9eQxdbXM3TEOYdyYlMPcVxArUf5eScewir
	 hEWtt1EUazFdKiR43A5MPFLq2Alaxct7ljDvVSJjbSZrmAn9ea8VG29ldnR7whp2mq
	 TRCg/V35fvUMmkN3GypmFYSJDue68oKlbG0E9R5twOeymD4crApMh+EtdfjC+6fHJD
	 26tKzO8qUopUmYMutwDq4cMlN8yet+P1wcn7lTyvkjtm2g5PF06uKv/qwZuN42R5yI
	 kZB2n2KFEMaOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6B5C8085A;
	Wed, 30 Dec 2026 08:33:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 45BF31A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 08:33:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4341F606A3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 08:33:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hDsWyZsO--H2 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 08:33:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DB6226068F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DB6226068F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 08:33:25 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c5a4df40fd7so393771366b.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 00:33:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798619603; x=1799224403;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6kTFHDekQZZQdJJtV4UT+5AfNDgkfleptgJ/gaoZi3s=;
 b=2lOfjyJW18Q7CyT8yn1VixaNivXaFBKPEBSVBbNNHgm/MwXfDg16XEjIP9GmhuHYRg
 2hSxtpnc1UVae3MvEARWlfiS1X/Fbq/LWDLWmKAAGHMrdmKU/5Vmm/FcThjorlKnFlm5
 4nqUlt5/m9W1fMU1cM9wg/gwMtz4iTbe/9kUFzJBF+PLngK7M9JhRoDs1Qr3kom+3xpG
 RF0Bz55dqMAshGvBQJuJ/sR2WBydC8opfJsZio7CnRnAr4jedHVSCYDurKtRxKsXlzZ7
 zd9mi2QzieNqMLX/ICPEvHc1OF9cjfmOvjiLB8is2RTiUhKHwny92sl3vRkgfO3XJJRp
 ifVQ==
X-Gm-Message-State: AB4q+uF8Qtl4Yfty0ge8Ko+Pt6gNM61l+xrppz9ZALOTiFL8M5YrjRbk
 9PhWYwlt9R3MN4TV11EjsTOnqWd5MgEUjKK/OcHmeSVDZ/dg1MEnNREzZLqvnA==
X-Gm-Gg: AZFdTZdKlIUSRhslyLGrWDxhMsBjDPM4yqqB+BYvQ6hRwg1ygeXyuTLuQl3xMaxcmgA
 NRDPjme61tPrdOr+/O1edd92vSWlUzzu1FT1/gYXB4eaLyQH2194KS239L6WwATrOG+z7ofp4dv
 0GebfMIAjztX9N87cCHS9D7i63ejrWZZBj/Au8jRKjrGzKlL+x6Yl9UKXZLZcn3GP1+1co3T+Yq
 rbSQtEJAdXzYsCJWv+sAJocUPxIfwN8QbgNfdFVFXv9MmJO0/7cBfQcz4t7eSRZuTbPhdh8VvZ2
 DvlYxQMpdZCrn+u3xAE9zs9mpEr3kVaDViBcUlUoeCKa0YSk0dyl8OJjNq+QzS+krzRMguVVCU3
 dWqJAiclBxuUpasAnPuPvmPYWMsd6/JrBj4huSC3EMwcOMIwuleKlnVrFzjs5XBJVJnBWe05KWh
 JBw2bG5xICo2vfXQBQU4Jy18qkHM7jpbGE6wPZbHQDxr/atkwaH2X/oOLJ98LRAo7kM4sS5D+u1
 eMYDxD7daQcDjO6Czkxnzn4x1bRLP4+Vrf9Tg8q+SuUHCtvvWoD3J2vSSdY9+c+F3Xbj4QaJ6UJ
 dp48XgO7lovcF51bDMxZtLC5vQbMiS/+pJEogZxrQWp1EPGsv0LJ7KACpWs7tqUry/U9Bg8vawz
 Iq/b/pE8Ao4N+GdIhc3VLpAMlks6GHg==
X-Received: by 2002:a17:907:94d1:b0:c51:bcdc:15ba with SMTP id
 a640c23a62f3a-c59ea946c49mr1556832266b.43.1798619603222; 
 Wed, 30 Dec 2026 00:33:23 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65ec05sm974928966b.76.2026.12.30.00.33.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 00:33:21 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 09:33:21 +0100
Message-Id: <20261230083321.2125904-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pynacl: fix build without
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport the upstream commit that drops wheel from the build
requirements and switches to an SPDX license expression.

Fixes:
https://autobuild.buildroot.org/results/623ae9844224b9a1e275f6a4927672739eea6eac
https://autobuild.buildroot.org/results/ad1ce6e8b0cf0ecf7e26365d1ceedcfd0d89ec1e
https://autobuild.buildroot.org/results/e900c6202e405037c84325b54e82d404c3df39db

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...ld-requirement-and-use-an-SPDX-licen.patch | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 package/python-pynacl/0001-Remove-wheel-build-requirement-and-use-an-SPDX-licen.patch

diff --git a/package/python-pynacl/0001-Remove-wheel-build-requirement-and-use-an-SPDX-licen.patch b/package/python-pynacl/0001-Remove-wheel-build-requirement-and-use-an-SPDX-licen.patch
new file mode 100644
index 0000000000..4c476e2cbe
--- /dev/null
+++ b/package/python-pynacl/0001-Remove-wheel-build-requirement-and-use-an-SPDX-licen.patch
@@ -0,0 +1,86 @@
+From 450c4ca6831fd45b9301ff8bc5c3db425aafa514 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Wed, 30 Dec 2026 00:26:23 +0100
+Subject: [PATCH] Remove wheel build requirement and use an SPDX license
+ expression (#996)
+
+* Remove wheel from build-system requirements
+
+The setuptools build backend does not need wheel to be listed explicitly.
+setuptools >= 70.1 ships its own bdist_wheel implementation, and older
+versions request wheel themselves via get_requires_for_build_wheel().
+
+Listing it breaks builds without build isolation in environments that do
+not provide wheel, e.g. Buildroot:
+
+  ERROR Unmet dependencies:
+          wheel
+                  wanted: any
+                  found: not installed
+
+Assisted-by: Claude:claude-opus-5-5
+
+* Use an SPDX license expression in pyproject.toml
+
+setuptools deprecated the TOML table form of project.license as well as
+the license classifiers (PEP 639), and will stop supporting the former on
+2027-02-18. Use a plain SPDX expression and drop the classifier.
+
+Move the list of license files from setup.cfg to project.license-files,
+so that all license metadata lives in one place.
+
+SPDX expressions in project.license need setuptools >= 77, so raise the
+minimum version to 77.0.3. This makes the 74.0.0 exclusion redundant.
+
+Assisted-by: Claude:claude-opus-5-5
+
+Upstream: https://github.com/pyca/pynacl/commit/29f19b432da07c8b81e78f36955a03557ed69266
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 7 +++----
+ setup.cfg      | 6 ------
+ 2 files changed, 3 insertions(+), 10 deletions(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 97aae1b..c3c8c63 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,8 +1,7 @@
+ [build-system]
+ # Must be kept in sync with `dependencies` below
+ requires = [
+-    "setuptools>=61.0.0,!=74.0.0",
+-    "wheel",
++    "setuptools>=77.0.3",
+     "cffi>=1.4.1; platform_python_implementation != 'PyPy' and python_version < '3.9'",
+     "cffi>=2.0.0; platform_python_implementation != 'PyPy' and python_version >= '3.9'",
+ ]
+@@ -18,9 +17,9 @@ authors = [
+     {name = "The PyNaCl developers", email = "cryptography-dev@python.org"}
+ ]
+ description = "Python binding to the Networking and Cryptography (NaCl) library"
+-license = {text = "Apache-2.0"}
++license = "Apache-2.0"
++license-files = ["LICENSE", "licenses/LICENSE.libsodium.txt"]
+ classifiers = [
+-    "License :: OSI Approved :: Apache Software License",
+     "Programming Language :: Python :: Implementation :: CPython",
+     "Programming Language :: Python :: Implementation :: PyPy",
+     "Programming Language :: Python :: Free Threading :: 3 - Stable",
+diff --git a/setup.cfg b/setup.cfg
+index 92bcaa1..aeaf8e9 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -1,9 +1,3 @@
+-[metadata]
+-license = Apache-2.0
+-license_files = 
+-	LICENSE
+-	licenses/LICENSE.libsodium.txt
+-
+ [flake8]
+ ignore = E203,E501,W503,W504
+ select = E,W,F,I
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
