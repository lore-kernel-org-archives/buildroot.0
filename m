Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4F9606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HjulSEt8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdM3uBGZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88A896064B;
	Sat, 26 Dec 2026 17:48:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zkm5h4HNvgt8; Sat, 26 Dec 2026 17:48:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3A37560631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307301;
	b=AVG4L9bWZeWSFQj+5NlTcYmY3SlFkeiKKkG1xxhFzgbHmJ5eWa3WLNiLoM/0u8gLY7Kn
	 XQRkRW/5ElsbYG3/eJK761wBiNoOjFrvhXAmFRZuJfN5HQW5/RrVaaZbsF1TxY87oNuPH
	 R4mNVxUyXb5jrMx06OaZKyBFCJk39dwfJZ/5/KIcri0UQACjVN6yJVfeqy9orPPsbrVTm
	 cwdZcWWAz7FsPWK6lzw2StpBxeAV9EVYBsKVVHhuHIYtn+TA6paeb9jxyFGq+c9Pj+Vrb
	 JRQ0C2uz18nl3vhN3dBwdrfIwKT3+7RdjuR2c8/gQkyktafDhbX+31p/uGCC2ZXO8Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=90R8cWj5XnnkRUGzdr6/lcBaWXgdUCXmrzGD3MAvpkI=;
	b=MtX9HDC4S2Jee9VIDHJEywBsFcSi+rTQSNFBLb0tDA389cL4wuH0/0nP+KfE8vlfoF/L
	 vcje/dM781PmPB7TgdK0dAirxZdLLqVsfVkOGTxwczupBdqqvJIDG8mUNlKAmdYP4D8Jk
	 6PiWmzkedFI5Dx9YomRd/BZXXzobOI0zJUcG38qxl4UCB+Cur4Ksvu0EOMwIlTSUhYO8E
	 4ubQd09ujtnisuG5AqfinU01iOzwoQuQ13Owpzd2gbHwOOTPF9oviJiT0qSw6khKyEED7
	 m95JxNMFUxJYLb7+SQUBBRGvnE5dRPZUEYXQWX+2LjGxFi2gGT/NoFm8bZM3og+Wmvg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdM3uBGZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307301;
	bh=90R8cWj5XnnkRUGzdr6/lcBaWXgdUCXmrzGD3MAvpkI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HjulSEt8xpyj/WQsq3xOQ2kKJccobalab+y7kkFP1BvvJfqNzJhq2hLyF3NrZDCG1
	 od0BAYVxK7DdKhOCs1xqDWPh1RUgFVtgBj0SkofIkF70P5CGW52ntG6XDrXyKcI9kx
	 3gLJcS/U7zrXg6OipFkmBMxKuVPABfcCOiyfdjxc8xgUXJtljlXMAgF9Rtt/WoFqSF
	 HCsrTTFj0u+NaqRkCE9yEF3ixo5BXZif+UjY7Gj26aStG/vt8G0w1cs/L91fmyCjjl
	 KP6U4BNQbkMyq1x9JJDiUvqDkGia7NJ7tIwZiMuvVYbUFYdIw/EbDh/gwwF9t2caQN
	 OmTe7TxSkLfbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A37560631;
	Sat, 26 Dec 2026 17:48:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0E1E22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A77B760665
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 23qyBZY3r7Jl for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:48:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E61FE60631
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WdM3uBGZ
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E61FE60631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:09 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so1638327f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798307288; x=1798912088; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eeRMTmThmnMPu7LMPq2aMH5gIJuH6/WowdGYQmn/600=;
 b=WdM3uBGZ+g5/pCKVO4ihOr4JBGrCEpezhtGhnTyjr2NIXS5AlV3m8Q7VjBbGR5omJf
 faa/OyBgRfdamTP+cHgtdRC6o4c3zN0zhHOTpkK4+3LwjzShnd28zjUCf8synBTRNnNm
 2Kjp0KLohDGpVxPmKeLsO6DURk8aWiBLr0cIAI5lcOP/gxtzVyDKjVMqWTAUZk8AW54N
 9u0XL7zQtMGp4AZTkdPqr7GaxAEPYhTUL2RMzOA9/AeA/1pjs1RI1vQeo3Yqn1Gon1hV
 Lrizg5X99gC24NlK7LMfKI1UtfokIYzMHhmPnQHFefXeYk/dUYTXFyZeHs3thjfrynWL
 ekHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798307288; x=1798912088;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eeRMTmThmnMPu7LMPq2aMH5gIJuH6/WowdGYQmn/600=;
 b=1BxFX5u7ja8P5OVZgaLrNu9j+ecLhrGPAFedcE1lTaeSFRaRjkk9nh8U2obiKHsO7L
 LDhz5uOHAmTRETIRtNShscv7rg4+IZvT9B3TfbFIkMzjcCweutAnQ+oyPrtEoQAraDKD
 ikfK6SEVjhopzhNtqGcVGDodfrEZ/4oQYorPHyW8QO8qxCfnXR/U4ax/zVxPK5dKaDJI
 xNsPV9xFGwkogoYS5RW5a5EbQ2+OA7Rw14WFgqqaA0JtVdpqmTMzshU/r8GFNlNOQ7T8
 DnlaTZWG+D0ngyHwW8HPsPiifvd/dnMHzG+89TrxZBaO2RzNcpNnWUQG04G2SYiJEDKU
 lsuQ==
X-Gm-Message-State: AB4q+uEvul0wJg3nTBzTBlmWy9UI2xjxCTS8NLZFTApALloPqu442fuN
 3YsRDClp4wotCwjbuPTX+uU+a3uLSsIYz08mAootrwOwSflXTxZGsmBiUsGISZ9e
X-Gm-Gg: AZFdTZemoHHJFppH0eIrjwF2Ke2qsfUexPtXsTd8sRttBHGFevKv3Ulih9p7qO+MODH
 k1ew9LAntXEbEGuwfoX3xRHIEzI+Y1geCih70JV8xNMWejfyMt705JXuHzo9wTSL7B26Kt1+5LO
 1f4E/h4Y1liyL4t6QWmNOv8dnxzSikRjQYxbU7CHAFNim13B3hi11K24YFlvy6H/U8neg5qE1kM
 GPy5CKB9zCfg8NxZovMDlIu4Tt3/u88CKGaJOl6odv2yEcJj9SKQk4ncuP493ATnkXGVOYKINR1
 BkVDkfkH6Wl9zYmfqQo/rcgNmTpOzdk+uRjpt1uvrVPb4Rmt8NJ5w24U0zJEjiTq/cLQSKk858l
 FiXIKCjNX2vqLkV3NWwojq5PDRO/yFfveRNwxiGxZxDgiT0ic41IMtRj69fjSNP2q6enL82jfQm
 B2C9pV+LUIg7rklQnFgRYERh4v3LzwKxj/V/2+JlPa7Ybf9tpwXJRyvhdExVwr1nxArDhmJ712E
 wDujO+BWOHvACm3pLnS5dX9cd1n9sHzhbyrCl+E2uCp9bc9Si2EvmG9rEHzAoBr+K6q1Pp37n68
 PMbZefyzp18hRxvVxOyTgNTXD/FfkW79Uf5pcZpiA27r/pstOjk2Pu8Qtw0JUOjM5+5f6HrzyYq
 JqPoFbO1ZN1hh6l5ANg==
X-Received: by 2002:a5d:6f04:0:b0:4ef:e29:395e with SMTP id
 ffacd0b85a97d-4effb7520a2mr23098680f8f.0.1798307287542; 
 Sat, 26 Dec 2026 09:48:07 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm26564839f8f.52.2026.12.26.09.48.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 09:48:07 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 18:47:51 +0100
Message-ID: <20261226174753.581875-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 5/7] docs/manual: build with Sphinx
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
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build the manual, now in MyST Markdown, with Sphinx and the Read the
Docs theme. The HTML manual has one page per chapter and a sidebar to
move around. It will be hosted on Read the Docs, which builds it from
.readthedocs.yaml.

The make targets stay the same:
- manual-html builds the HTML manual in output/docs/manual/html/.
- manual-split-html is now the same as manual-html.
- manual-text builds output/docs/manual/manual.text, in a single file
  as before.
- manual-pdf and manual-epub build manual.pdf and manual.epub.

The host needs the Python packages listed in
docs/manual/requirements.txt. The PDF also needs LaTeX and latexmk.

conf.py adds to the first page:
- the version, date and git revision, as the old manual did;
- the logo, in the HTML manual only. The PDF has it on a centered
  title page.

The PDF chapter titles are on the left, as in the old PDF.

Each output format has its own Sphinx cache (doctrees), so a format
never reuses pages read for another one. Read the Docs shares one cache
between all the formats, so conf.py reads the first page again when the
format changes.

Make the changes the conversion script cannot do:
- manual.md becomes index.md. index is the first page Sphinx looks
  for.
- The version banner and the logo go away from it: conf.py adds them.
- S01syslogd is included from package/busybox/, where it is in the
  tree. manual.mk no longer copies it next to the sources.
- The image of adding-packages-tips is read from docs/images/.
- The host requirements and the writing rules name the tools and the
  syntax of the new manual.

The asciidoc-document infrastructure stays, for the documents of
br2-external trees.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
The PDF was built with pdflatex, not with latexmk. "make manual-pdf"
was not run.
The project still has to be created on readthedocs.org.
Preview: https://buildroot-temp.readthedocs.io/en/latest/
Depends on:
- patch 4/7, the manual in Markdown

 .readthedocs.yaml                           |  21 +++
 Makefile                                    |   4 +-
 docs/manual/_static/buildroot.css           |   4 +
 docs/manual/adding-packages-directory.md    |   2 +-
 docs/manual/adding-packages-tips.md         |   2 +-
 docs/manual/conf.py                         | 162 ++++++++++++++++++++
 docs/manual/{manual.md => index.md}         |   5 -
 docs/manual/manual.mk                       |  55 ++++++-
 docs/manual/prerequisite.md                 |  10 +-
 docs/manual/requirements.txt                |   3 +
 docs/manual/writing-rules.md                |   8 +-
 support/dependencies/check-host-asciidoc.sh |   2 +-
 12 files changed, 252 insertions(+), 26 deletions(-)
 create mode 100644 .readthedocs.yaml
 create mode 100644 docs/manual/_static/buildroot.css
 create mode 100644 docs/manual/conf.py
 rename docs/manual/{manual.md => index.md} (86%)
 create mode 100644 docs/manual/requirements.txt

diff --git a/.readthedocs.yaml b/.readthedocs.yaml
new file mode 100644
index 0000000000..26ee152269
--- /dev/null
+++ b/.readthedocs.yaml
@@ -0,0 +1,21 @@
+# Read the Docs configuration, to build the Buildroot manual
+# https://docs.readthedocs.io/en/stable/config-file/v2.html
+
+version: 2
+
+build:
+  os: ubuntu-24.04
+  tools:
+    python: "3.13"
+
+sphinx:
+  configuration: docs/manual/conf.py
+  fail_on_warning: true
+
+formats:
+  - pdf
+  - epub
+
+python:
+  install:
+    - requirements: docs/manual/requirements.txt
diff --git a/Makefile b/Makefile
index 1bb9b4b3e2..1c1451dc00 100644
--- a/Makefile
+++ b/Makefile
@@ -1222,8 +1222,8 @@ help:
 	@echo
 	@echo 'Documentation:'
 	@echo '  manual                 - build manual in all formats'
-	@echo '  manual-html            - build manual in HTML'
-	@echo '  manual-split-html      - build manual in split HTML'
+	@echo '  manual-html            - build manual in HTML, one page per chapter'
+	@echo '  manual-split-html      - same as manual-html'
 	@echo '  manual-pdf             - build manual in PDF'
 	@echo '  manual-text            - build manual in text'
 	@echo '  manual-epub            - build manual in ePub'
diff --git a/docs/manual/_static/buildroot.css b/docs/manual/_static/buildroot.css
new file mode 100644
index 0000000000..79b82b1f8f
--- /dev/null
+++ b/docs/manual/_static/buildroot.css
@@ -0,0 +1,4 @@
+/* The logo has a transparent background: keep it small in the sidebar */
+.wy-side-nav-search > a img.logo {
+	max-width: 120px;
+}
diff --git a/docs/manual/adding-packages-directory.md b/docs/manual/adding-packages-directory.md
index 906db93c5f..7fa478a223 100644
--- a/docs/manual/adding-packages-directory.md
+++ b/docs/manual/adding-packages-directory.md
@@ -629,7 +629,7 @@ not start before `S40network`. The scripts are started in alphabetical
 order, so `S01syslogd` starts before `S01watchdogd`, and `S02sysctl`
 starts thereafter.
 
-```{literalinclude} S01syslogd
+```{literalinclude} ../../package/busybox/S01syslogd
 ```
 
 Scripts should use long form options where possible for clarity.
diff --git a/docs/manual/adding-packages-tips.md b/docs/manual/adding-packages-tips.md
index a31e8d8583..1a3360f23d 100644
--- a/docs/manual/adding-packages-tips.md
+++ b/docs/manual/adding-packages-tips.md
@@ -223,7 +223,7 @@ need to do AUTORECONF).
 
 You can see on the release page if it's an uploaded tarball or a git tag:
 
-![](github_hash_mongrel2.png)
+![](../images/github_hash_mongrel2.png)
 
 - If it looks like the image above then it was uploaded by the
   maintainer and you should use that link (in that example:
diff --git a/docs/manual/conf.py b/docs/manual/conf.py
new file mode 100644
index 0000000000..677491f2c6
--- /dev/null
+++ b/docs/manual/conf.py
@@ -0,0 +1,162 @@
+# Sphinx configuration of the Buildroot manual
+#
+# The manual is built with "make manual" (see docs/manual/manual.mk), or
+# by Read the Docs (see .readthedocs.yaml).
+
+import datetime
+import os
+import re
+import subprocess
+import time
+import types
+
+from sphinx import addnodes
+from sphinx.util.console import darkgreen
+from sphinx.util.nodes import inline_all_toctrees
+
+TOPDIR = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
+
+
+def br2_version():
+    """Return the Buildroot version.
+
+    make gives it in the environment. Read the Docs does not run make,
+    so read it from the Makefile.
+    """
+    version = os.environ.get('BR2_VERSION')
+    if version:
+        return version
+    with open(os.path.join(TOPDIR, 'Makefile')) as f:
+        m = re.search(r'^export BR2_VERSION := (\S+)', f.read(), re.M)
+    return m.group(1) if m else 'unknown'
+
+
+def git_revision():
+    try:
+        return subprocess.run(['git', 'rev-parse', '--short', 'HEAD'], cwd=TOPDIR,
+                              capture_output=True, text=True, check=True).stdout.strip()
+    except (OSError, subprocess.CalledProcessError):
+        return 'unknown'
+
+
+def build_date():
+    # SOURCE_DATE_EPOCH makes the release manual reproducible
+    epoch = int(os.environ.get('SOURCE_DATE_EPOCH', time.time()))
+    return datetime.datetime.fromtimestamp(epoch, datetime.timezone.utc).strftime('%Y-%m-%d')
+
+
+def write_single(builder, _docnames):
+    """Write the whole manual in a single text file."""
+    root = builder.config.root_doc
+    tree = inline_all_toctrees(builder, set(), root, builder.env.get_doctree(root),
+                               darkgreen, [root])
+    # The text writer does not know the markers of the inlined documents
+    for node in list(tree.findall(addnodes.start_of_file)):
+        node.replace_self(node.children)
+    tree['docname'] = root
+    builder.env.resolve_references(tree, root, builder)
+    builder.write_doc(root, tree)
+
+
+def single_text(app):
+    """With "-b text -t single", make a single text file."""
+    if app.builder.name == 'text' and app.tags.has('single'):
+        app.builder.get_outdated_docs = lambda: 'all documents'
+        app.builder.write_documents = types.MethodType(write_single, app.builder)
+
+
+def add_banner(app, docname, source):
+    """Add the version banner to the first page, and the logo to the
+    first page of the HTML manual. The PDF has the logo on its title
+    page."""
+    if docname != app.config.root_doc:
+        return
+    title, _, text = source[0].partition('\n\n')
+    banner = (f'Buildroot {br2_version()} manual generated on '
+              f'{build_date()}\nfrom git revision {git_revision()}')
+    if app.builder.format == 'html':
+        text = text.replace('```{toctree}',
+                            '![](../images/logo.png)\n\n```{toctree}', 1)
+    source[0] = '\n\n'.join([title, banner, text])
+
+
+def reread_root_doc(app, env, added, changed, removed):
+    """The first page depends on the output format. Read the Docs builds
+    all the formats with the same doctrees: read the first page again
+    when the format changes."""
+    if getattr(env, 'br2_format', None) == app.builder.format:
+        return []
+    env.br2_format = app.builder.format
+    return [app.config.root_doc]
+
+
+def setup(app):
+    app.connect('source-read', add_banner)
+    app.connect('env-get-outdated', reread_root_doc)
+    app.connect('builder-inited', single_text)
+
+
+project = 'Buildroot'
+author = 'The Buildroot developers'
+copyright = author
+release = br2_version()
+version = release
+root_doc = 'index'
+
+extensions = ['myst_parser']
+myst_enable_extensions = ['colon_fence', 'deflist']
+myst_url_schemes = ['http', 'https', 'ftp', 'mailto', 'irc']
+exclude_patterns = ['requirements.txt']
+
+# Most code blocks are not of a single language
+highlight_language = 'none'
+
+html_theme = 'sphinx_rtd_theme'
+html_title = f'Buildroot {release} manual'
+html_logo = '../images/logo.png'
+html_static_path = ['_static']
+html_css_files = ['buildroot.css']
+html_favicon = '../website/favicon.png'
+
+latex_logo = '../images/logo.png'
+# The title page: everything centered, the logo on top
+LATEX_TITLEPAGE = r'''
+\makeatletter
+\renewcommand{\sphinxmaketitle}{%
+  \let\sphinxrestorepageanchorsetting\relax
+  \ifHy@pageanchor\def\sphinxrestorepageanchorsetting{\Hy@pageanchortrue}\fi
+  \hypersetup{pageanchor=false}%
+  \begin{titlepage}%
+    \begingroup
+      \def\endgraf{ }\def\and{\& }%
+      \pdfstringdefDisableCommands{\def\\{, }}%
+      \hypersetup{pdfauthor={\@author}, pdftitle={\@title}}%
+    \endgroup
+    \centering
+    \py@HeaderFamily
+    \vspace*{2cm}
+    \sphinxincludegraphics[width=6cm]{logo.png}\par
+    \vspace{2cm}
+    {\Huge \@title \par}
+    \vspace{1cm}
+    {\LARGE \py@release\releaseinfo \par}
+    \vfill
+    {\Large \@author \par}
+    \vspace{0.5cm}
+    {\large \@date \par}
+  \end{titlepage}%
+  \setcounter{footnote}{0}%
+  \let\thanks\relax\let\maketitle\relax
+  \clearpage
+  \if@openright\cleardoublepage\else\clearpage\fi
+  \sphinxrestorepageanchorsetting
+}
+\makeatother
+'''
+latex_elements = {
+    # Plain LaTeX chapter titles, on the left
+    'fncychap': '',
+    'preamble': LATEX_TITLEPAGE,
+}
+latex_documents = [('index', 'manual.tex', 'The Buildroot user manual', author, 'manual')]
+epub_basename = 'manual'
diff --git a/docs/manual/manual.md b/docs/manual/index.md
similarity index 86%
rename from docs/manual/manual.md
rename to docs/manual/index.md
index ecac32d7e7..a82c8bed4f 100644
--- a/docs/manual/manual.md
+++ b/docs/manual/index.md
@@ -1,8 +1,5 @@
 # The Buildroot user manual
 
-Buildroot {sys:echo $BR2_VERSION} manual generated on {localdate}
-{localtime} from git revision {sys:git rev-parse --short HEAD}
-
 The Buildroot manual is written by the Buildroot developers.
 It is licensed under the GNU General Public License, version 2. Refer to the
 [COPYING](https://gitlab.com/buildroot.org/buildroot/-/blob/master/COPYING)
@@ -10,8 +7,6 @@ file in the Buildroot sources for the full text of this license.
 
 Copyright (C) The Buildroot developers \<<buildroot@buildroot.org>\>
 
-![](logo.png)
-
 ```{toctree}
 :caption: Getting started
 
diff --git a/docs/manual/manual.mk b/docs/manual/manual.mk
index ca5a14f838..1eab10bfc3 100644
--- a/docs/manual/manual.mk
+++ b/docs/manual/manual.mk
@@ -4,12 +4,53 @@
 #
 ################################################################################
 
-MANUAL_SOURCES = $(sort $(wildcard docs/manual/*.adoc) $(wildcard docs/images/*))
-MANUAL_RESOURCES = $(TOPDIR)/docs/images
+MANUAL_SRC_DIR = $(TOPDIR)/docs/manual
+MANUAL_BUILD_DIR = $(BUILD_DIR)/docs/manual
+MANUAL_OUTPUT_DIR = $(O)/docs/manual
+MANUAL_SPHINX = sphinx-build -q -d $(MANUAL_BUILD_DIR)/doctrees/$@
 
-define MANUAL_INIT_SCRIPT_REF
-	cp package/busybox/S01syslogd $(@D)/S01syslogd
-endef
-MANUAL_POST_RSYNC_HOOKS += MANUAL_INIT_SCRIPT_REF
+.PHONY: manual-check-dependencies
+manual-check-dependencies:
+	$(Q)if ! sphinx-build --version >/dev/null 2>&1; then \
+		echo "You need Sphinx on your host to generate the manual," \
+			"see docs/manual/requirements.txt"; \
+		exit 1; \
+	fi
 
-$(eval $(call asciidoc-document))
+# One page per chapter, with a sidebar
+.PHONY: manual-html manual-split-html
+manual-html manual-split-html: manual-check-dependencies
+	@$(call MESSAGE,"Generating HTML manual")
+	$(Q)$(MANUAL_SPHINX) -b html $(MANUAL_SRC_DIR) $(MANUAL_OUTPUT_DIR)/html
+
+.PHONY: manual-text
+manual-text: manual-check-dependencies
+	@$(call MESSAGE,"Generating text manual")
+	$(Q)$(MANUAL_SPHINX) -b text -t single $(MANUAL_SRC_DIR) $(MANUAL_BUILD_DIR)/text
+	$(Q)mkdir -p $(MANUAL_OUTPUT_DIR)
+	$(Q)cp $(MANUAL_BUILD_DIR)/text/index.txt $(MANUAL_OUTPUT_DIR)/manual.text
+
+.PHONY: manual-epub
+manual-epub: manual-check-dependencies
+	@$(call MESSAGE,"Generating ePub manual")
+	$(Q)$(MANUAL_SPHINX) -b epub $(MANUAL_SRC_DIR) $(MANUAL_BUILD_DIR)/epub
+	$(Q)mkdir -p $(MANUAL_OUTPUT_DIR)
+	$(Q)cp $(MANUAL_BUILD_DIR)/epub/manual.epub $(MANUAL_OUTPUT_DIR)/manual.epub
+
+# Needs LaTeX and latexmk on the host
+.PHONY: manual-pdf
+manual-pdf: manual-check-dependencies
+	@$(call MESSAGE,"Generating PDF manual")
+	$(Q)$(MANUAL_SPHINX) -b latex $(MANUAL_SRC_DIR) $(MANUAL_BUILD_DIR)/latex
+	$(Q)$(MAKE1) -C $(MANUAL_BUILD_DIR)/latex LATEXMKOPTS=-silent all-pdf
+	$(Q)mkdir -p $(MANUAL_OUTPUT_DIR)
+	$(Q)cp $(MANUAL_BUILD_DIR)/latex/manual.pdf $(MANUAL_OUTPUT_DIR)/manual.pdf
+
+.PHONY: manual
+manual: manual-html manual-text manual-pdf manual-epub
+
+.PHONY: manual-clean
+manual-clean:
+	$(Q)rm -rf $(MANUAL_BUILD_DIR) $(MANUAL_OUTPUT_DIR)
+
+clean: manual-clean
diff --git a/docs/manual/prerequisite.md b/docs/manual/prerequisite.md
index 887ad239fd..af23ea5819 100644
--- a/docs/manual/prerequisite.md
+++ b/docs/manual/prerequisite.md
@@ -121,13 +121,13 @@ between distributions).
 
 - Documentation generation tools:
 
-  - `asciidoc`, version 8.6.3 or higher
+  - the Python packages listed in `docs/manual/requirements.txt`
 
-  - `w3m`
+  - LaTeX and `latexmk` (required for the pdf manual only)
 
-  - `python` with the `argparse` module (automatically present in 2.7+ and 3.2+)
-
-  - `dblatex` (required for the pdf manual only)
+  - `asciidoc`, version 8.6.3 or higher, `w3m` and `dblatex`, only for
+    the documents of br2-external trees (see
+    [](#asciidoc-documents-tutorial))
 
 - Graph generation tools:
 
diff --git a/docs/manual/requirements.txt b/docs/manual/requirements.txt
new file mode 100644
index 0000000000..3f2a5d7383
--- /dev/null
+++ b/docs/manual/requirements.txt
@@ -0,0 +1,3 @@
+myst-parser==5.2.0
+sphinx==9.2.0
+sphinx-rtd-theme==3.1.0
diff --git a/docs/manual/writing-rules.md b/docs/manual/writing-rules.md
index ae5ddfd7dc..05826e9ccb 100644
--- a/docs/manual/writing-rules.md
+++ b/docs/manual/writing-rules.md
@@ -221,11 +221,11 @@ image sdimage.img {
 
 ## The documentation
 
-The documentation uses the
-[asciidoc](https://asciidoc-py.github.io/) format.
+The documentation uses the [MyST](https://myst-parser.readthedocs.io/)
+flavor of Markdown, and is built with [Sphinx](https://www.sphinx-doc.org/).
 
-For further details about the asciidoc syntax, refer to
-<https://asciidoc-py.github.io/userguide.html>.
+For further details about the MyST syntax, refer to
+<https://myst-parser.readthedocs.io/en/latest/syntax/typography.html>.
 
 ## Support scripts
 
diff --git a/support/dependencies/check-host-asciidoc.sh b/support/dependencies/check-host-asciidoc.sh
index fc5fcba443..0fe275c8e4 100755
--- a/support/dependencies/check-host-asciidoc.sh
+++ b/support/dependencies/check-host-asciidoc.sh
@@ -15,7 +15,7 @@ major=`echo "$version" | cut -d. -f1`
 minor=`echo "$version" | cut -d. -f2`
 bugfix=`echo "$version" | cut -d. -f3`
 
-# To generate the manual, we need asciidoc >= 8.6.3
+# To generate asciidoc documents, we need asciidoc >= 8.6.3
 major_min=8
 minor_min=6
 bugfix_min=3
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
