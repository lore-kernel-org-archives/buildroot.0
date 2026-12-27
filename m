Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4865C606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 16:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HYLdnvKw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SThXP6e8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24EFA605D8;
	Sun, 27 Dec 2026 16:34:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfYprAW2kgIV; Sun, 27 Dec 2026 16:34:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C3F03605DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798389273;
	b=gtMmYof8KfvXi1JoeAxLPxTkvq/qL5HAi0uOHPk6XVy1IJ4TMR5O4O4s9AGcJl1Pdwwb
	 MpTpB617J0f0XemJiM06YrmytftYUpomkQjJNqb/CN4WhoYkCrtsjkmpM/94cTnZ2Vanq
	 mwd4OqWzYlbrAWiJCuwAiU8NDY6E0MVNM67BQ+nw+nu/D8rmVJ/XAUFrkwecVMSLS103k
	 5SWWoxfS9cCPrwCaVjsw+ZKZ29rWSOxkCybBDkw9x4HbRkksfyTUN93ojuVyMEITCdhEj
	 iBd2kySqEHLWuLImqKjfudraO8yCm6ynYDuUjAdp56Pijfm384FFbHzQM6iv51b3Log==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798389273;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zT5FuWVi2ZdFDygaAJ6ZHQ+H80Rorh1vqjUZzznMKHA=;
	b=aIPj9yyS6+rpx2yClmEdrzvjlMZUz9cH/LpO9dMJOmisUS0C+LVvaxeYUhL5cNi5OX/R
	 03NTSVKb1RKbCdtTB2KFVkC0KYFHy7bjtfRa7IKgzla8Dk6CKTEkKXef3vUfKA9ov64Kv
	 F9cRgBwapsZyYbyEhGfPpHfLWVpPAyEGrLjdVUIc+ZAn+JczvlX3ZHc8C1Ayw0iW7gZVv
	 KPm2eZkPifKf2WnIXQpKavTHTWy1dWW8sdONCl2w5pNu7o4wZBGoLcZsEC5/tNYxOABwo
	 To5ENeYmTh95z4vpqsBdCmmVWcTUG1nDuCCoLk7CirKA+unhWHgHUFKgj7mGvL42rqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SThXP6e8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798389273;
	bh=zT5FuWVi2ZdFDygaAJ6ZHQ+H80Rorh1vqjUZzznMKHA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HYLdnvKwZWcgxPWJpCEWcu6LNiSezUxQfVP8c7UG2Hj/Fgbg9VgN14IMEWWLRKGhJ
	 rIbouD2cKUEKxZzwtMJhHz0CiTJ6XfKnKv5Bto3CwdVWCo0blxedrHJbqYOA5IjGOL
	 GqoG/AUlYLuH63Ev8SuTlaWb8hTqV0Myt4KPzdjpjsMMfjKC0YNsNbGOLe25+jQ1d+
	 IIQEPPTJAneFtYoi87Mgn/dTrjRHvSKBpKZxNOT6a1gdBxT+zVsbwIQV1MmBPu55Qg
	 uXyoHfqY2L5knEjp/ZPpbAe6HdjQDWpmpicAYRKfxxoBh+XebOyJVhI+7OKW3MkBO0
	 M0p4RRhB2SAqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C3F03605DB;
	Sun, 27 Dec 2026 16:34:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F327DD1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D8F10605DE
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XvGmuqsku5U6 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 16:34:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 578D5605D8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SThXP6e8
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 578D5605D8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:29 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so2970172f8f.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 08:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798389268; x=1798994068; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dtMl9B7SLlW8RzLRtyK2nZZQmQDfF6e+60+rS2hT+Pk=;
 b=SThXP6e81fumgDoVyTjJXj0Klz7FAdaxGIVa4OjtDpwKqdaLYa/HjrwUjVEPvQ64wO
 sKUxtkLeQq4N7aNAhdvlZq6+Idgmjr3uibct2lQ4gG733RU3mQp9oDRzO5FayjCLLQ6f
 M85a4f7aijxP7ByPNgRtP3Y1o081kSE68S+R/HejItJ+/kEXPvogmMbBqkqMGBQzI0EP
 Jk5vy4f0eG8N8GFVVlhbYlENg5HyO5MNhX/VQrwIrpK1dQlFqH0W3nzNvcpE5XGY56dZ
 mH9RjL3c6o2rm8uoPu2va6vvxTzjgGTIBbgyeF05OqfQGlBSSB1mTFNNKcwE95t9idkl
 4rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798389268; x=1798994068;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dtMl9B7SLlW8RzLRtyK2nZZQmQDfF6e+60+rS2hT+Pk=;
 b=kp+iZf1VReSFVbRokUDfCYn+oScbcoZKgvXUdi2qPUBUs0Ajpj5D3lx/jSulaKPbmD
 eROffwhF4qdkqn2V6y1f2pi/6UyGkRQ+ESDebMYNJCP5WJBc/dt4A0o9Uvh1wSe5EICF
 E8UVf+Pn8Uohu7I4iqGN1cIxGV5e+6Zc1aqlHhhBLF4IIWr+y3oij9vYMz0KJlHR4tdT
 LGyz1dRJZ8Y3p2GhEPeOL5LRnp5eo6nkjrZpLjICOGeihdq27lhcwJzsN2H1XVBVWVv5
 DSHSlD4CttZFp9tamYiXKaGqg4JBYFCGneJGHuKZrm6U5oitN3V8J8vvWLrFOtDyX0y8
 idIg==
X-Gm-Message-State: AB4q+uEalxkUIY/1usa7HbJ6xAinNerKTw3B4ZjW8mcdSzVyh1J38d1E
 IZQhC4HKLtCKHpcCdjsEVK6XaG2UIfnV4juPII3m1JaQYDScgiI08s7JkGjBDSGx
X-Gm-Gg: AZFdTZe0je12E+Kf0/C9839SQ7V4DxqCizeVTkgjvRX3OCkhe1C56aKBe3m0oiKdQel
 XuWNOp03DIXlFQ169UD+sGgYZgiYc2bnCfTDSQujQSrqX4KXazp0nl97MTJIq9cg5VGpXew5JE+
 U/840CmfRlzKL6H2JvwTna8g7NTdAWde0ijiRMr2DvRHYTH34sVFyZtqzxO+VTOUYp0KK/4bqog
 c9d/mtATWRIadZVhpKw6TDFWxEQBTjZp1QXpXxogIjo67D1E8Mc9d0jt5sWzh0CF3+zOY0FB9ZY
 pfox4cAs8XdSf5a13KqWJusuM+JvMOMl80pV2wV0aUp7ODx8IIE1MblQp2pUpxQg728fSeLKsqG
 D76xIvzM5u0SMBdHDms0Od0/7embptvZ7eoQNFm8OqyoGWewSBIuZ/gNSr7kUPsJ9s+559qIh6m
 bQQjNiUFfHUeFuGBw/THWaWNf2B3W4mkwebT33zVTJ93jGvrgP4CQMVb5R3/2EYfBNy7lVJ+cGo
 p/PAdn1f/zDTkJKzsQRdwg6JSCq8ExC0VMWXWJQAW/z/IYx/lAXa+B64djpdpUH25P7Wz757J2+
 k9j3uN2F40S5JWIjUnllIv3F1ZgUf7RUKHluZnnLjRim8nNngZ6t13QkifFmAyadrIVwfH8CapR
 dTd7k2y19YJN5CZXomQ==
X-Received: by 2002:a5d:4d42:0:b0:4ef:ce41:c36f with SMTP id
 ffacd0b85a97d-4eff7c2a2bdmr25368571f8f.26.1798389268150; 
 Sun, 27 Dec 2026 08:34:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm34500626f8f.15.2026.12.27.08.34.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 08:34:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 17:34:12 +0100
Message-ID: <20261227163413.345825-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227163413.345825-1-angelo.compagnucci@gmail.com>
References: <20261227163413.345825-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 6/7] docs/manual: add the board pages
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is hard to find how to use Buildroot on a given board, or if a
board is supported at all. The board readmes have this information,
but they are only in the sources.

Add a "Boards" section to the split HTML manual, with a page for each board
readme. The pages are grouped by vendor. Each page:
- includes the readme of the board,
- lists the defconfigs that use it,
- names the readme file.

A defconfig belongs to the readme closest to the board files it uses.
When it uses no board file with a readme, it belongs to the readmes
that name it. A last page lists the defconfigs with no readme.

conf.py makes the pages in docs/manual/boards/ when the manual is
built, so that Read the Docs gets them too. They are not committed.

The section is only in the split HTML manual, the one on Read the Docs.
In the single page manual, it would double the size and make searching
harder.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- add the boards to the split HTML manual only. In v1 they were also in
  the ePub

The section is empty without the readmes in Markdown.
Depends on:
- patches 2/7 and 3/7, the board readmes in Markdown
- patch 5/7, the Sphinx build

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226174753.581875-7-angelo.compagnucci@gmail.com/

 .gitignore          |   3 +
 docs/manual/conf.py | 233 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 236 insertions(+)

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
index a2c4d1a5ee..6f14a21795 100644
--- a/docs/manual/conf.py
+++ b/docs/manual/conf.py
@@ -77,6 +77,237 @@ def fix_single_links(app, doctree, _docname):
             ref['refuri'] = '#' + uri.rsplit('#', 1)[1]
 
 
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
+def has_boards(app):
+    """Only the split HTML manual has the boards. They would make the
+    others twice as big, and searching in them harder."""
+    return app.builder.name == 'html'
+
+
+def make_board_pages(app):
+    if not has_boards(app):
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
+    """Add the boards to the table of contents of the split HTML manual."""
+    if docname == app.config.root_doc and has_boards(app):
+        source[0] += '\n' + '\n'.join(toctree([f'{BOARDS_DIR}/index'], 'Boards'))
+
+
 def add_banner(app, docname, source):
     """Add the version banner to the first page, and the logo to the
     first page of the HTML manual. The PDF has the logo on its title
@@ -118,6 +349,8 @@ def setup(app):
     app.connect('env-get-outdated', reread_root_doc)
     app.connect('builder-inited', single_text)
     app.connect('doctree-resolved', fix_single_links)
+    app.connect('builder-inited', make_board_pages)
+    app.connect('source-read', add_boards_section)
 
 
 project = 'Buildroot'
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
