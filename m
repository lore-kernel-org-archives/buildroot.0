Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5143C606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 16:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JudGKsDY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnKLbpV4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 305DE808D2;
	Sun, 27 Dec 2026 16:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0BpyppW_hw8q; Sun, 27 Dec 2026 16:34:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 40518808AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798389278;
	b=tEe9ob3J0GfBeR1W/G8qCDa8dIbqU1mVL1UprveqsByUzolTR2BMnWorHT4DDfAzPleu
	 D+srfqCex4Ss+DuWKN8lBWLaMPMsnbUeIQyJJdEJlJ+nybAx0l1Qi6JeDyaULf5ZDpK2M
	 9KeIJWQcZbbdIRP0tJ/lexmnOrpnvS5R94WXToFjUD2g2ybUKqcCNMZuFI2fj6Id5/DNC
	 pby0yWY01Z7SY2NCIzyol1mT4/0dMPKHZh6nZxGhZ8tyLGNDGIg99k2brG+PwQfCYYQU2
	 NqO93GGVN13YVj69n/jEHorUvXwLjS2qyO47SrT4pQv/7Rx6mcDk9/cIiBYSwBYSF6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798389278;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=FOOvPkMmTpnI8LcMvvRPUsZiHNlTP5Du8d7JoJob8J0=;
	b=NHaRqOIRkZ68MVDRtgy44MtqMtTdboXicmrFJaB175OHZmcG5r4psgFy4OJ+BqsfY3MM
	 Fp0Amc/zfsyc0aDD6ViwhXbfKGVJoUe4w+e6kdMwD4atjni439mTAuGeOPeBqOK+skeS6
	 Wj8F4vi0AdXPsC3Nhi44WHdpmJ+zOeJVxf1D+0BQXFDHZCOqtNuaQnWMVQSpZoN4TG96K
	 2k9WeR6jhNNb2AKDma37O7PvLjNDPTD9IGMgN4La0VFkL7FOspGjax4BEOFyvzE4YpOqK
	 4nA2cza2UyksosYNHheFOrUxfDanKSW30f2TcwO+chIvJOJsOA4+7vRy4w5ho19QGmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnKLbpV4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798389278;
	bh=FOOvPkMmTpnI8LcMvvRPUsZiHNlTP5Du8d7JoJob8J0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=JudGKsDYDZHFuZidYpGZQ7AnKc/CXBD6ID01DupbMbvI+0sQTPTQwrsdbBmCkxQ4q
	 vpTDB8k4RRIYA9+LEr7lWe70PhMJ9BMfnqUwBlK4itquN6s++GazqfBJHHGJng12RG
	 g0vflEjGxh/udOCJtKnwd8CwYYzfi9mf1PyL1PEdNxAvX87hcEyIHPrbGnIC+1utRJ
	 zlTUYV+I1v9xTGQer4Ma/EnX2ica+8/KseaPXZ3lPWqJTgcVSw4uzsM01lD/smPB3z
	 9omEXQUBqO51qV+lw17kYqEqOXRAfxpmpNwJ39W8gHLrvIk6RxBkZtmzbztWw4+0GN
	 M+7XhiWUBCWrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40518808AD;
	Sun, 27 Dec 2026 16:34:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D7EFD1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 535D5808A6
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lNUAe6t-Aymy for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 16:34:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 74E1D808BB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nnKLbpV4
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 74E1D808BB
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:29 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so1195089f8f.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 08:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798389267; x=1798994067; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kwKOjHwwks/A8XOIaq07bbFwmRxpjT0JKt7V+3CYE6g=;
 b=nnKLbpV4NRKFzg/Y2UmXQJG5xPVobDpDiMd8ZD0neo+xwdoc9ElwdR6vxtt+BfQZBF
 Kp/k5RSnlZZzhMttMs3KXV+ahKcvzWztBmX7PtWIyI1WBUXM/aSdHBct36mNM34YsV8h
 sxWP3GqwViZhIIMulrLBUnJY54jX0wP6PDY6hkvZ04L1iU+TAymHmpcb2bAi+G/dMOs4
 76s4z5Tojt1dRkQoqLLq0Y0/HA+xksgQ/kDUSomKbU3U0y9FRqEfu2ys7K0XC5ssAs0n
 I5fI+hjU4a0iWcuz8YUWX5GWXldN9ctPcs7b5k1smt56MOuC1Ba+3I11PQDuE0kyH3gN
 INEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798389267; x=1798994067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kwKOjHwwks/A8XOIaq07bbFwmRxpjT0JKt7V+3CYE6g=;
 b=kJFKDz5XWSR+G5mM8KJCv1+suhwgdE+qESQ45DHBN/E4Gf2LsIVyedIvKYiHoCyoTo
 etcJhGfN9KMzY8OdHfm5Yz9+jBV6YZuU657uxp1SxB9Q7lmwSmvG3f6O+jic0WbL3caN
 tvng5E2LRZUHBi/B7kmWWtAc7JGwbKmLnHj5d0WD7vZYey4LF2kKxWmoe3iATzyq4D4h
 ACOE+jbLmQhLINBSX6w2Pe5f7xAJW4ED80gEZLsAg4QnxF0MNlo7a3qMcDeOKhCDTJjP
 8GkDd6969aodQblO5Q9yQdzDa3y9FD7sFcJ0yPhTnJGBguU316YXwfnFKG44P2TfTw6z
 misA==
X-Gm-Message-State: AB4q+uH/jcGq67SYHoJ6oX9XaiUwM3grqrP7FXV6d0PseiGuo3kJFpux
 R12LAi4RM6F3Cv7UzlnHGq14+r9Z4PGnwNP+g7tHda8xIh7ZxcpL1nOXm9k6WwwW
X-Gm-Gg: AZFdTZeTchvqWzusJlZMaklfI6T2CObQL/5Qlxy3fV1/X1L3b46/f64IE6RQW+rJzdA
 PfOtNM3SoXhA1U/KqqOHcZRBDZEP5W8oAekoGbA6QaEy7vdOykoYd14RtjALJXQR8KeCWe3yv5h
 sbFHlfd4wbZki0IOYst56CkaiLV0EQ3dci5e1vfOMgxSlGmEQburqcjPmfttMuzRrUx3YlNtCKg
 P1So88CU+e9Ja1PF7ZHLvpp0MhITpNPRQBw+2D64FLPsD59VxeFIToCBrCphzKW5C7xWPbpeNhv
 J9xjFA2KQ2JV1gtLSisNU5L0opnyu+0KynrtzOZzRP8ewnXfzTom4vh/4RYBf3cyPGt1oVQkHhZ
 w1pvg2v/ZQd6/XzvBcFVJj0dpa2Ju6RvGIF0X14QGfOOalvABJ4D2+aZBPSjSLLe8z96+TOjZIk
 hTgfXh9oR3Aasr8gpm/mT6Tw5zYPZbDIH2NXafm3GmQpggU7F9MCxQ3HKpmd1fCMe9pm8BISqRe
 GRTY7JP9GAQBpQj191WskvS1meSzZl0TofDl+wbnYufBHU+/JK8KCJ+FXmOJ/HfFntVEkS2bftb
 G3J7k+kQZcxiIW+KH6tnB/+hzfdJ7/K+0HyScoA6/m+YykI3pFvLOT9T0G932vvGSV1WUVKd
X-Received: by 2002:a05:6000:26d0:b0:4f1:3f54:2d0 with SMTP id
 ffacd0b85a97d-4f13f540363mr19538685f8f.2.1798389267112; 
 Sun, 27 Dec 2026 08:34:27 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm34500626f8f.15.2026.12.27.08.34.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 08:34:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 17:34:11 +0100
Message-ID: <20261227163413.345825-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227163413.345825-1-angelo.compagnucci@gmail.com>
References: <20261227163413.345825-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 5/7] docs/manual: build with Sphinx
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
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build the manual, now in MyST Markdown, with Sphinx and the Read the
Docs theme. It will be hosted on Read the Docs, which builds it from
.readthedocs.yaml.

The make targets stay the same:
- manual-html builds output/docs/manual/manual.html, the whole manual in
  one page as before.
- manual-split-html builds output/docs/manual/html/, with one page per
  chapter, a sidebar and a search box.
- manual-text builds output/docs/manual/manual.text, in a single file
  as before.
- manual-pdf and manual-epub build manual.pdf and manual.epub.

Read the Docs shows the split manual. It also publishes the single page,
as manual.html, with a link at the top of the sidebar. The download menu
has it as a zip file, next to the PDF and the ePub.

The host needs the Python packages listed in
docs/manual/requirements.txt. The PDF also needs LaTeX and latexmk.

conf.py adds to the first page:
- the version, date and git revision, as the old manual did;
- the logo, in the HTML manual only. The PDF has it on a centered
  title page.

In the single page, Sphinx writes some links as #document-page#section,
which do not work. conf.py corrects them.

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
Changes v1 -> v2:
- manual-html builds the whole manual in one page again, as manual.html
  [Fiona Klute]
- manual-split-html builds one page per chapter
- Read the Docs: publish the single page too, with a link in the sidebar
  and a zip in the download menu
- correct the links Sphinx writes in the single page

"make manual-pdf" was not run here, latexmk is missing. Read the Docs
builds the PDF.
The project still has to be created on readthedocs.org.
Preview: https://buildroot-temp.readthedocs.io/en/latest/
Single page: https://buildroot-temp.readthedocs.io/en/latest/manual.html
Depends on:
- patch 4/7, the manual in Markdown

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226174753.581875-6-angelo.compagnucci@gmail.com/

 .readthedocs.yaml                           |  28 +++
 docs/manual/_static/buildroot.css           |   4 +
 docs/manual/adding-packages-directory.md    |   2 +-
 docs/manual/adding-packages-tips.md         |   2 +-
 docs/manual/conf.py                         | 186 ++++++++++++++++++++
 docs/manual/{manual.md => index.md}         |   5 -
 docs/manual/manual.mk                       |  65 ++++++-
 docs/manual/prerequisite.md                 |  10 +-
 docs/manual/requirements.txt                |   3 +
 docs/manual/writing-rules.md                |   8 +-
 support/dependencies/check-host-asciidoc.sh |   2 +-
 11 files changed, 291 insertions(+), 24 deletions(-)
 create mode 100644 .readthedocs.yaml
 create mode 100644 docs/manual/_static/buildroot.css
 create mode 100644 docs/manual/conf.py
 rename docs/manual/{manual.md => index.md} (86%)
 create mode 100644 docs/manual/requirements.txt

diff --git a/.readthedocs.yaml b/.readthedocs.yaml
new file mode 100644
index 0000000000..f41538b634
--- /dev/null
+++ b/.readthedocs.yaml
@@ -0,0 +1,28 @@
+# Read the Docs configuration, to build the Buildroot manual
+# https://docs.readthedocs.io/en/stable/config-file/v2.html
+
+version: 2
+
+build:
+  os: ubuntu-24.04
+  tools:
+    python: "3.13"
+  jobs:
+    post_build:
+      # Also publish the manual in one page, as manual.html
+      - sphinx-build -q -d /tmp/doctrees -b singlehtml docs/manual /tmp/manual
+      - cp /tmp/manual/index.html $READTHEDOCS_OUTPUT/html/manual.html
+
+sphinx:
+  configuration: docs/manual/conf.py
+  fail_on_warning: true
+
+# htmlzip is the single page manual
+formats:
+  - htmlzip
+  - pdf
+  - epub
+
+python:
+  install:
+    - requirements: docs/manual/requirements.txt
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
index 0000000000..a2c4d1a5ee
--- /dev/null
+++ b/docs/manual/conf.py
@@ -0,0 +1,186 @@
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
+from docutils import nodes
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
+def fix_single_links(app, doctree, _docname):
+    """In the single page manual, Sphinx writes a link to a section as
+    "#document-page#section". Keep only "#section"."""
+    if app.builder.name != 'singlehtml':
+        return
+    for ref in doctree.findall(nodes.reference):
+        uri = ref.get('refuri', '')
+        if uri.startswith('#document-') and uri.count('#') > 1:
+            ref['refuri'] = '#' + uri.rsplit('#', 1)[1]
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
+def add_single_page_link(app, docname, source):
+    """On Read the Docs, start the sidebar with a link to the single
+    page manual, which .readthedocs.yaml puts next to this one."""
+    url = os.environ.get('READTHEDOCS_CANONICAL_URL')
+    if docname == app.config.root_doc and app.builder.name == 'html' and url:
+        source[0] = source[0].replace(
+            '```{toctree}',
+            f'```{{toctree}}\n:hidden:\n\nSingle page manual <{url}manual.html>\n```\n\n```{{toctree}}', 1)
+
+
+def reread_root_doc(app, env, added, changed, removed):
+    """The first page depends on the output format. Read the Docs builds
+    all the formats with the same doctrees: read the first page again
+    when the format changes."""
+    if getattr(env, 'br2_format', None) == app.builder.name:
+        return []
+    env.br2_format = app.builder.name
+    return [app.config.root_doc]
+
+
+def setup(app):
+    app.connect('source-read', add_banner)
+    app.connect('source-read', add_single_page_link)
+    app.connect('env-get-outdated', reread_root_doc)
+    app.connect('builder-inited', single_text)
+    app.connect('doctree-resolved', fix_single_links)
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
index ca5a14f838..1f666f6dfd 100644
--- a/docs/manual/manual.mk
+++ b/docs/manual/manual.mk
@@ -4,12 +4,63 @@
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
+# The whole manual in one page
+.PHONY: manual-html
+manual-html: manual-check-dependencies
+	@$(call MESSAGE,"Generating HTML manual")
+	$(Q)$(MANUAL_SPHINX) -b singlehtml $(MANUAL_SRC_DIR) $(MANUAL_BUILD_DIR)/singlehtml
+	$(Q)mkdir -p $(MANUAL_OUTPUT_DIR)
+	$(Q)cp $(MANUAL_BUILD_DIR)/singlehtml/index.html $(MANUAL_OUTPUT_DIR)/manual.html
+	$(Q)cp -r $(MANUAL_BUILD_DIR)/singlehtml/_images $(MANUAL_BUILD_DIR)/singlehtml/_static \
+		$(MANUAL_OUTPUT_DIR)
+
+# One page per chapter, with a sidebar and a search box
+.PHONY: manual-split-html
+manual-split-html: manual-check-dependencies
+	@$(call MESSAGE,"Generating split HTML manual")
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
+manual: manual-html manual-split-html manual-text manual-pdf manual-epub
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
