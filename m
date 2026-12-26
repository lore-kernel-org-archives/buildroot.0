Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7EB606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZM60cQ9y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ft9/R+gc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16FF96066E;
	Sat, 26 Dec 2026 17:48:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ll4BBDUMYa24; Sat, 26 Dec 2026 17:48:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F070260658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307306;
	b=f8XYRtCRmfltWmUzmrOA+u5lKj62JmRs4EjfX41QsoPf52sZOAGegtxUijoeVquvK53J
	 KvBWETo0qxzTDSyZm94ucMvNCk0THXhgpsSaLmiI4BEHxJNbLMCcbN79xOvedezUzPgq/
	 vhD7HYaeodz2/W42Nx13nFx4MI8MOMyy6U8XAdL6grHnFjkNhp1kSHGYY62qevz3Wb02A
	 4ORqaBNj/FKrlC43bH55qNcaEO3byYiihuWZ1t8M5uh4pqi7hfPRuIijJEVgH9mc8M9FL
	 fWGo4CyPeXoGjkkmzcOR3cEr3LUR3vIZy2jq0ZIDNVWZjUc7cKERr1BUcjkC/SOWPVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=W9OTDs5LlGCZVQ4G1RxdUwntQ6qqmXEWGYGPBEU49rg=;
	b=b/a4JNtGfdhWe2U9dUqX4vCBh+QecbmJlQYcM+s2uYYVLg9crongXmbP/ui4t2WV/Dqd
	 gjz1jrtj+CsJBp1GWYf0czXVdQ4XCK2KJ3WAaDWCh+y8/YutcHizdqClX9kpb8aivdlfX
	 0dB5T3DPR/zWJuVYuI6Nctdfm0A0gBvSOSRNeciNGeKQmeO+5iAljYWfmD+NH4pl/YafQ
	 VjiSOaudbPSyrZphcvWcVfHW7oT/xHvvmFkeAM3DVenoPn8vOX3Mi58Q5tZ++Re7Ua6JR
	 RFfV7Kd8QEDZpcW5+h0bp1rnaAO7GwMt/PNLjx5ffJi1D00Hbp1U42agpTzj3K3zqwQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ft9/R+gc";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307306;
	bh=W9OTDs5LlGCZVQ4G1RxdUwntQ6qqmXEWGYGPBEU49rg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ZM60cQ9y59cnDq1vOwCMI0g+44F97caCmc500tafwKjrN5dW9H1FoTdIwgtpLHoc6
	 hDffZgPSOinPEVlHsoh2gxpX1Rb2dUyCsAjr+6pSvN5aw/ommITWXJQPpVLulmsqDu
	 ojS7028kwKayipBoUYDPCCzRtQ7mYcTh6nJ7oWs+FDoigRbyIP5jZNYMYsxjjKYoUG
	 jCu/ZgP9D4xybo4axcDhqhWjkXlkdWzJNladgv9IZLfSZnXJZ6xaP8ytS9GxWR5x4n
	 ZGvFIRPTQxNKs/ky61RvtQyvGeS4Hwd3WrJIGEktXMKVIyh73alhqbnXluIaGyFstV
	 ++QcvgjemCVeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F070260658;
	Sat, 26 Dec 2026 17:48:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EF8E22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 34B5E60688
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ormqg36YrSyu for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7D0676062A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ft9/R+gc
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7D0676062A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:11 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so3300165f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798307289; x=1798912089; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=muot1Et0Mfx52jj+W8wRo8PJBJ5TIth/vHjoVlPHk2U=;
 b=ft9/R+gcdfwSrlZYYBzTOxJhsdnaE+/2YSpGmdB7j6U/OYIqq8PtlPPkDvSeyEe5jm
 6zxgYiLes+RhD7yUfIJsGwsF3Hil1yJGD4/v3BpJuSONcWdeqI7qZu8Cnmb6JOaFTlI6
 Emdq4K/3Y4qRLRGr4HiW0Wis/OgbySqR8XcfSZn3bJrhNG+CwevO1MUJ9GfnrNxSyXko
 d7AAaXTf9DGxseYZ1h/NIe+tQpj2hCXE/kYEwAjDZJbhgubOKdKxbpuDqfOJOIJPfpGC
 khplNzeYaRjjxXTK+0HPZlZBsQO7yY4+UFLs+kR12OVbIjvoPs9o5O9MmxSve2RNeaf2
 8Msg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798307289; x=1798912089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=muot1Et0Mfx52jj+W8wRo8PJBJ5TIth/vHjoVlPHk2U=;
 b=WljXUb1jbSKpKENnfyBp7bn89XzNZZalkQkKUlWYearAGhCM+jVAYDwGAY8cbCkQL9
 deqBNWNeit3+5575+lD8Gy0afJTcQiUOj5ja7Uft3Jth+N8eZ6zJS04A2dOVBUD0jlWT
 /2mi3Oik7U47i/TKvM0bYsbHaggZufV3Q9O7qjdbB8eBJ66tBxxYqFpUKnarhVzy45t2
 d1dKJH2jC5BZCXd4OLGuXu1EPvdpWzf6aAfNjzYjnZsncFDl8aZEy1J3fWDHUjcLHylz
 oULBR88v6z05/KDGgZuO1jQMHM+EShQ8SOtEbhZ7GDwcq9IsxE4gHytx+qWDibchc4OT
 CLoA==
X-Gm-Message-State: AB4q+uHYnJ2BBLVy7KIAjmB9srWlJCS9ccymnB8m5lIarOWUZ6x3fHdu
 wRxWYuMGvXvcxJsQJhRzxoV/q6BLt5zNBqZy/H1APsMFuV8E9GzTfeGMrC4VCEGr
X-Gm-Gg: AZFdTZdd9Smsy+fOcPwcD9+HpraeKZsurIDfACw0HDtAp5ESvSfaVc7KTnWCJsibA3v
 k57MS3gF1McFhaMfpb/S8y20TnodSSJq4dtcTQJYlNxoKmxQCSAsR2OgMAEoi5l3lJfsHqE2cYl
 30PSF6L6s6eGxddum9JwcvxZpKMFOLFvB1dzZqndpzgP9NPorIAD1nSSKWpDK++FdEXiEcJ7ApR
 Rn3Q9DHw/hJ8gSph/kWfJPp2MFTVwl8SN7lXMnms7MgRR3Eds3y6olgN28KBqAf2Z391Q7I/nfU
 BJuMW+u25tbYwv+NzXfN3Zmr5hXqKNpEHHVutTxkow/kODl5QjDnlfdYNlRo9QSwYf0Ymbjh4lf
 UhPYJ8TKGwlspMW8fumF+2Z3dtfOP3/gH8c4eipKjr5PBBuqpiLyXda1nrXZIBfJD+x7wfhSUnR
 dsEW0uhX49QWgMjV5ANcfpUMh5zmtYBEZ+CcRXLfLKuPwi3A4ZWJcCBeBj5bZv6RLNw/dmJFAQH
 YPsUjRAy5Lw6saKRlu2dav8xREHCqZL4UU408Jt2GZlKAWk8hp3oDmoVaVgSUMD/lYc5U0yeCvR
 aw7J4CSdDcqNb6HiOktqi3RXU+GfpC1iZaR5ZNYQdJTPn+6MPKSRyFGm4phUmY7CcV67vv6t
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id
 ffacd0b85a97d-4f00dc01f9bmr26869402f8f.33.1798307289265; 
 Sat, 26 Dec 2026 09:48:09 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm26564839f8f.52.2026.12.26.09.48.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 09:48:08 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 18:47:52 +0100
Message-ID: <20261226174753.581875-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 6/7] docs/manual: add the board pages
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is hard to find how to use Buildroot on a given board, or if a
board is supported at all. The board readmes have this information,
but they are only in the sources.

Add a "Boards" section to the HTML manual, with a page for each board
readme. The pages are grouped by vendor. Each page:
- includes the readme of the board,
- lists the defconfigs that use it,
- names the readme file.

A defconfig belongs to the readme closest to the board files it uses.
When it uses no board file with a readme, it belongs to the readmes
that name it. A last page lists the defconfigs with no readme.

conf.py makes the pages in docs/manual/boards/ when the manual is
built, so that Read the Docs gets them too. They are not committed.

The section is only in the HTML manual. The PDF, text and ePub manuals
stay as they are.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
The section is empty without the readmes in Markdown.
Depends on:
- patches 2/7 and 3/7, the board readmes in Markdown
- patch 5/7, the Sphinx build

 .gitignore          |   3 +
 docs/manual/conf.py | 228 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 231 insertions(+)

diff --git a/.gitignore b/.gitignore
index fb20b03daf..7371f23b2f 100644
--- a/.gitignore
+++ b/.gitignore
@@ -14,3 +14,6 @@
 *~
 *.pyc
 /br.log
+
+# Board pages made when the manual is built
+/docs/manual/boards/
diff --git a/docs/manual/conf.py b/docs/manual/conf.py
index 677491f2c6..4d8841607a 100644
--- a/docs/manual/conf.py
+++ b/docs/manual/conf.py
@@ -65,6 +65,232 @@ def single_text(app):
         app.builder.write_documents = types.MethodType(write_single, app.builder)
 
 
+# Board pages ----------------------------------------------------------------
+#
+# Every board readme (board/**/readme*.md) gets a page in the "Boards"
+# section of the HTML manual. The pages are made in boards/ when the
+# manual is built: they only include the readme and list the defconfigs
+# that use it.
+
+BOARDS_DIR = 'boards'
+
+
+def board_readmes():
+    """Return {readme path relative to TOPDIR: (vendor, page name)}."""
+    readmes = {}
+    board = os.path.join(TOPDIR, 'board')
+    for root, dirs, files in os.walk(board):
+        dirs.sort()
+        for name in sorted(files):
+            if re.match(r'readme.*\.md$', name):
+                rel = os.path.relpath(os.path.join(root, name), TOPDIR)
+                parts = rel.split(os.sep)[1:-1]
+                suffix = name[len('readme'):-len('.md')].replace('_', '-')
+                page = '-'.join(parts[1:]) + suffix
+                readmes[rel] = (parts[0], page)
+    return readmes
+
+
+def board_defconfigs(readmes):
+    """Return {readme: [defconfigs]} and the defconfigs with no readme."""
+    texts = {}
+    for readme in readmes:
+        with open(os.path.join(TOPDIR, readme)) as f:
+            texts[readme] = f.read()
+    dirs = {os.path.dirname(r): r for r in readmes}
+    found = {r: [] for r in readmes}
+    orphans = []
+    configs = os.path.join(TOPDIR, 'configs')
+    for name in sorted(os.listdir(configs)):
+        if not name.endswith('_defconfig'):
+            continue
+        with open(os.path.join(configs, name)) as f:
+            paths = set(re.findall(r'board/[\w.+/-]+', f.read()))
+        # The readme closest to the files the defconfig uses
+        matches = set()
+        for path in paths:
+            d = os.path.dirname(path)
+            while d not in dirs and '/' in d:
+                d = os.path.dirname(d)
+            if d in dirs:
+                matches.add(dirs[d])
+        if not matches:
+            # Or the readmes that name the defconfig
+            matches = {r for r, t in texts.items() if re.search(rf'\b{name}\b', t)}
+        for readme in matches:
+            found[readme].append(name)
+        if not matches:
+            orphans.append(name)
+    return found, orphans
+
+
+# How vendors and boards write their names, when the name of their
+# directory does not tell it
+BOARD_NAMES = {
+    'aarch64-efi': 'AArch64 EFI',
+    'aspeed': 'ASPEED',
+    'asus': 'ASUS',
+    'bananapi': 'Banana Pi',
+    'beagleboard': 'BeagleBoard',
+    'boundarydevices': 'Boundary Devices',
+    'bsh': 'BSH',
+    'compulab': 'CompuLab',
+    'coolpi': 'Cool Pi',
+    'friendlyarm': 'FriendlyARM',
+    'hp': 'HP',
+    'librecomputer': 'Libre Computer',
+    'linksprite': 'LinkSprite',
+    'loongarch64-efi': 'LoongArch64 EFI',
+    'mangopi': 'MangoPi',
+    'octavo': 'Octavo Systems',
+    'olpc': 'OLPC',
+    'openblocks': 'OpenBlocks',
+    'orangepi': 'Orange Pi',
+    'pc': 'PC',
+    'pine64': 'PINE64',
+    'qemu': 'QEMU',
+    'sheevaplug': 'SheevaPlug',
+    'sifive': 'SiFive',
+    'solidrun': 'SolidRun',
+    'stmicroelectronics': 'STMicroelectronics',
+    'technexion': 'TechNexion',
+    'ti': 'TI',
+    'udoo': 'UDOO',
+    'uevm5432': 'UEVM5432',
+    'versal2': 'Versal Gen 2',
+    'visionfive': 'VisionFive',
+    'visionfive2': 'VisionFive 2',
+    'zynqmp': 'ZynqMP',
+}
+
+
+def board_title(vendor, page=''):
+    """Make a title from directory names: "qemu", "aarch64-virt" gives
+    "QEMU Aarch64-virt"."""
+    words = [BOARD_NAMES.get(vendor, vendor[0].upper() + vendor[1:])]
+    if page:
+        words.append(BOARD_NAMES.get(page, page[0].upper() + page[1:]))
+    return ' '.join(words)
+
+
+def write_if_changed(path, text):
+    """Write a file only when its content changes, so that Sphinx does
+    not read it again for nothing."""
+    try:
+        with open(path) as f:
+            if f.read() == text:
+                return
+    except OSError:
+        pass
+    os.makedirs(os.path.dirname(path), exist_ok=True)
+    with open(path, 'w') as f:
+        f.write(text)
+
+
+def defconfig_list(defconfigs):
+    if not defconfigs:
+        return []
+    return ['## Defconfigs', ''] + [f'- `{d}`' for d in defconfigs] + ['']
+
+
+def readme_include(readme, pagedir, title):
+    """Return the lines of a board page that include a readme.
+
+    The page has a single top level heading. When the readme starts
+    with the only top level heading it has, that heading is the title of
+    the page. Otherwise, the page gets the title given, and the headings
+    of the readme go one level down.
+    """
+    with open(os.path.join(TOPDIR, readme)) as f:
+        lines = f.read().split('\n')
+    # Top level headings, out of code blocks
+    level1 = []
+    fence = False
+    for n, line in enumerate(lines):
+        if line.startswith('```'):
+            fence = not fence
+        elif not fence and line.startswith('# '):
+            level1.append(n)
+    first = next((n for n, line in enumerate(lines) if line.strip()), 0)
+    include = os.path.relpath(os.path.join(TOPDIR, readme), pagedir)
+    if level1 == [first]:
+        title = lines[first][2:].strip()
+    out = [f'# {title}', '', '```{include} ' + include]
+    if level1 == [first]:
+        out.append(f':start-line: {first + 1}')
+    elif level1:
+        out.append(':heading-offset: 1')
+    return out + ['```', '']
+
+
+def board_page(srcdir, readme, page, title, defconfigs):
+    path = os.path.join(srcdir, page + '.md')
+    lines = readme_include(readme, os.path.dirname(path), title)
+    lines += defconfig_list(defconfigs)
+    lines += [f'Source: `{readme}`', '']
+    write_if_changed(path, '\n'.join(lines))
+
+
+def toctree(entries, caption=None):
+    lines = ['```{toctree}', ':maxdepth: 1']
+    if caption:
+        lines.append(f':caption: {caption}')
+    return lines + [''] + entries + ['```', '']
+
+
+def make_board_pages(app):
+    if app.builder.format != 'html':
+        # Keep the other formats as light as before
+        app.config.exclude_patterns.append(BOARDS_DIR)
+        return
+    srcdir = os.path.join(app.srcdir, BOARDS_DIR)
+    readmes = board_readmes()
+    defconfigs, orphans = board_defconfigs(readmes)
+    vendors = {}
+    for readme, (vendor, page) in readmes.items():
+        vendors.setdefault(vendor, []).append((page, readme))
+    index = ['# Boards', '',
+             'Buildroot has default configurations (defconfigs) for the boards',
+             'below. Each page is the readme of the board in the Buildroot sources.',
+             '']
+    entries = []
+    for vendor in sorted(vendors, key=str.lower):
+        pages = sorted(vendors[vendor], key=lambda p: p[0].lower())
+        entries.append(f'{vendor}/index')
+        if len(pages) == 1:
+            page, readme = pages[0]
+            title = board_title(vendor, page)
+            board_page(srcdir, readme, f'{vendor}/index', title, defconfigs[readme])
+            continue
+        vendor_page = [f'# {board_title(vendor)}', '']
+        sub = []
+        for page, readme in pages:
+            if page == '':
+                # The readme of the whole vendor directory
+                vendor_page = readme_include(readme, os.path.join(srcdir, vendor),
+                                             board_title(vendor))
+                vendor_page += defconfig_list(defconfigs[readme])
+                vendor_page += [f'Source: `{readme}`', '']
+                continue
+            board_page(srcdir, readme, f'{vendor}/{page}', board_title(vendor, page),
+                       defconfigs[readme])
+            sub.append(page)
+        write_if_changed(os.path.join(srcdir, vendor, 'index.md'),
+                         '\n'.join(vendor_page + toctree(sub)))
+    entries.append('no-readme')
+    write_if_changed(os.path.join(srcdir, 'index.md'), '\n'.join(index + toctree(entries)))
+    write_if_changed(os.path.join(srcdir, 'no-readme.md'), '\n'.join(
+        ['# Defconfigs without a readme', '',
+         'These defconfigs have no board readme yet.', ''] +
+        [f'- `{d}`' for d in orphans] + ['']))
+
+
+def add_boards_section(app, docname, source):
+    """Add the boards to the table of contents of the HTML manual."""
+    if docname == app.config.root_doc and app.builder.format == 'html':
+        source[0] += '\n' + '\n'.join(toctree([f'{BOARDS_DIR}/index'], 'Boards'))
+
+
 def add_banner(app, docname, source):
     """Add the version banner to the first page, and the logo to the
     first page of the HTML manual. The PDF has the logo on its title
@@ -94,6 +320,8 @@ def setup(app):
     app.connect('source-read', add_banner)
     app.connect('env-get-outdated', reread_root_doc)
     app.connect('builder-inited', single_text)
+    app.connect('builder-inited', make_board_pages)
+    app.connect('source-read', add_boards_section)
 
 
 project = 'Buildroot'
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
