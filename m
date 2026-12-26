Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534FC606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ljgp4UWE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swBqRJcX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1A5B940302;
	Sat, 26 Dec 2026 17:48:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ARPJ3yWuT2Ja; Sat, 26 Dec 2026 17:48:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1F561405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307286;
	b=Ct5VuEttgG0SzorXXEEPF4DdM/+PP/6g7F2kjZcc5e0n6X307tayJaxJwHgChJlwmaNV
	 Kog9UcpUie+GBUeFjKZsnwqjU4ShhlETfd8Oa11M6ZVkHbiEx/E6PM5QsDZpbXfjwq3oU
	 43HAum69ffdVd29hfb9ehKfEo2/yQcoMopvk62YWDDjovFuUkEiJ0N/QzZDQpOsawG1qG
	 1aq7iDWY5TR/ABKmclSdA8A+tUIyN8/qB0q+XxGLnIgYK1PK7uTgca/i29jfjVnD/g3vZ
	 RZ/lCOOpNqkRGMY8IE8pMr5vKoLUZydrVqx6Heuy4ZK8kLAq2EqFgPXaAYSIpOLRzIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=e2hcZm4O9+9IxlqYpE+dZmTXdUe1yzYiJxGMkCwg/x4=;
	b=mdHiuFb6kuMBUpGTXW3gBGMmRPOnLn6DEP8X1IARzuXMCHpytdD8ekAT7zcpXBn89wvd
	 KACquUaBuQggfjzZNhoCRW684pHELHHcB1wz3eSNywIRhQkKOHwXIuQHuNul+Alpa8Xdj
	 C6oTjBJas8IlPSN/dR4zrhFAD2r+q/RnOlk8uxjlwExOTxecVsqetWMv2X6QeuM+y+DX3
	 pJTCTLnXcmxRam57eMUxzrU//o/FVlwsemHtS8GwI/eTPl6MSoCGkj+JXFbgz/qhxaIOo
	 aYoy/lH/6AVGU0T9leUjlWqoMkdLGpleuoDgTpnAjiUHzf6seUgkBuB8fqKRga7cdCA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307286;
	bh=e2hcZm4O9+9IxlqYpE+dZmTXdUe1yzYiJxGMkCwg/x4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Ljgp4UWEGq+xsbb5EBA9mFVGxj3I5lP3oCN8nKdH0hZQY5ZL9QaqL4r974S+IJh+E
	 t8x/jzdLvHJ9qT5AcuWgpUnekAQB9y+9fEsw4CX5gibg1bEKZIcN67PM6Sf+YK2ZOt
	 77S6NYgi1pR40p3rUt1M/2tLNEtMnXJdRMU7PR0GQ84Fh9AhEwuKtqLvgFCT8KMO+y
	 rJ6YJnYsYB9bvmZ73F/hYKG0SlTG/ITIQRhOTAc5rXolG/1xgq5r+d0mVmk+5b3e3Y
	 M5W5oOUKbWBPhz9VYIR8PUDTQMtugWSzF7qEKapbn+YIjFu+jRNYAhoB5IJ0apsxkg
	 591H4LHh+ck2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F561405FB;
	Sat, 26 Dec 2026 17:48:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E83C32A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E546B605F3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:48:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ilp4j0tuvjZH for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:48:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D98D605D0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=swBqRJcX
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8D98D605D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:47:59 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so2751157f8f.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798307277; x=1798912077; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+bzFlC+8IVDPC58M+RhTXqQ2+8nUH9b5BE7NzxamRdk=;
 b=swBqRJcXaMEdDFzH9C/l0aRw4p0a5zXnKD2TCF4IVnHws2QatOTu+y55NF0LkWEOWK
 pDVxflZhBmooFBUqxVJxDejyW7mdEk6ZDYfOM8zmG8XiD7XPdHjydzWzdbNCa8pI/wsv
 jxoT8ew5r+3ulMHM3Y5soHdmmV6KrRfXTkR6VUxyL3MyYyeHIfb7LpBTL9dbZ3ocAFaP
 /jZdAtLkNIB16q71i6aMxPoicivYy7kP4p3ARbeiupwnrQAcU/IJ2cQbpFv4ej36NrSB
 064kszeHDHK8ci5VgD1Pfya00CDALYB6zViT3wyPx50n1fhhXLlhEc0CW/vKYMZ6de6w
 DjFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798307277; x=1798912077;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+bzFlC+8IVDPC58M+RhTXqQ2+8nUH9b5BE7NzxamRdk=;
 b=rIjs1nBUBMz4YpqQUOMTQjWWs2uwsH7yvVymjzsd3CuTpYgRaLG1Ykwm0UcYAZMvY+
 ey6Wu8BOVX7odIiyGak+KhcLUEQEmD6bxSxxk+1waOS5SDo2II/AfwRxOtqpg7e9LCDc
 e+uwTbF3SJE8G3e4FXZBEVHP2ZwrWZGy+YbqXWhkmZ4vDyrzF2z0t0WFjdOAFq6GBnr8
 ShSNtV/6tWeE6DYNjlYzpP3FodPJ1BThJzH3ExmmnEVDPKPCOXWCWgtTSJRdUbLlGgSU
 DUfbheCNGk/caKGpojmHMLTaLOQ+fqTVtwVAuiLkjZ9Xz/yPYqiCh+VuGoB480NeZi+u
 ywiw==
X-Gm-Message-State: AB4q+uHRWPgKKPyrWjZpk0Fj7/VYbqmS1ms/qiCBR/cO8M7XcROEzshF
 BsXU2gjvJXInQ0Br9YsF1eJuOhJry13WcdBfqeMtK0thomAohgVArFWMn7D/hLsS
X-Gm-Gg: AZFdTZflb6S3n8Av32pW9JB5z1iVfdf+Q9LLNnRlJaeDKGjuiElXNfiY2pdpYxmGw4D
 XUXR/Emc0TCOxRG+hD1lEj60CcVUBduuQKNJOVF2IpOGVDq+JZJI/1g254BsiE7/Nzby4975Sc7
 fx5BXcvFu+yLL4R5YibCPI/uXbFc4a7l1HTZjB2T015d1J16h8/8DsRTUe8qOjkHkP/emmfiDZc
 d+MupMfA+bShv71Pp/ERZ1X2QWSPUOkShrsBGA8ygCNRR1PR9fX2bk3N5sidDECh+q8q6LBdTp8
 m9G1wLAn57TdFbxtMbMvo+LbLdjew3AkBoqMw47mihY4QA/9HktdVRzjuY1xdYSKHFJkOoqB962
 muLx4Nhbers7rYoxfkDxNCC9mA4zpru98mE4mgvbHyX0oXlsBJj4cUmLwXFeAOkIAOD1S29cG7k
 TwUT90o+6w48fmwp9JsVCjpKGKnunoz/s2Z4OsWF6zDHlFAOI89/EtB1EkL0A7Roq2Gaogowf9d
 594Wvjf2JQ4KLFidQzF18X/ol11eyjvw6xiaZ4bG1IkZIoBcq0X/jWpdE2J+CXILWi1nU7VGIbm
 MGZYCVwqOd52E0RFUT+vZe35YZhMZTJivzGXjU32GXFzC7+pUJJtGBwO5ZM8S9Ds81Ci1ppJ
X-Received: by 2002:a5d:5d87:0:b0:48e:3ebc:d242 with SMTP id
 ffacd0b85a97d-4f00dc04243mr26579118f8f.37.1798307276878; 
 Sat, 26 Dec 2026 09:47:56 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm26564839f8f.52.2026.12.26.09.47.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 09:47:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 18:47:46 +0100
Message-ID: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/7] Board pages and a Markdown manual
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series does the "board documentation" item of the Buildroot ideas
list on elinux.org. It follows the RFC of December 13 [1], with the
conversion in a few big patches, as Thomas asked.

What it does:
- Convert the board readmes and the manual to Markdown, with a script
  that stays in the tree.
- Build the manual with Sphinx and the Read the Docs theme: one page per
  chapter, with a sidebar and a search box.
- Add a "Boards" section to the HTML manual, with a page per board
  readme and the defconfigs that use it.

A preview is here:
https://buildroot-temp.readthedocs.io/en/latest/

The patches:
- 1 to 3: the script and the board readmes. They do not need the rest,
  and can be applied first.
- 4: the manual, script output only. The manual cannot be built in this
  commit.
- 5 to 7: the Sphinx build, the board pages, and the documentation.

Patches 2, 3 and 4 are big. They can be made again on a newer master
with the commands in their commit messages.

How it was checked:
- The 231 board readmes have the same words before and after. Only the
  markup changes.
- start-qemu.sh runs the same command for the 48 qemu defconfigs.
- The HTML, text and ePub manuals build with no warning. The PDF was
  built with pdflatex, not with latexmk, which "make manual-pdf" uses.

Still to do:
- The project has to be created on readthedocs.org, from the GitLab
  repository. Its GitLab webhook then builds the manual on each push. No
  CI job is needed.
- The links to the manual on the website change after that. "make
  manual-html" now gives a directory instead of a single manual.html.

[1] https://lists.buildroot.org/pipermail/buildroot/2026-December/818540.html

Angelo Compagnucci (7):
  utils/docs-to-markdown: new script
  board/qemu: convert readme.txt files to Markdown
  board: convert readme.txt files to Markdown
  docs/manual: convert to Markdown
  docs/manual: build with Sphinx
  docs/manual: add the board pages
  docs/manual: document board readmes

 .gitignore                                    |   3 +
 .readthedocs.yaml                             |  21 +
 DEVELOPERS                                    |   7 +-
 Makefile                                      |   4 +-
 board/aarch64-efi/{readme.txt => readme.md}   |  52 +-
 .../acqua-a5/{readme.txt => readme.md}        |  27 +-
 .../arietta-g25/{readme.txt => readme.md}     |  27 +-
 .../altera/agilex5/{readme.txt => readme.md}  |  55 +-
 board/amarula/vyasa/{readme.txt => readme.md} |  31 +-
 board/andes/ae350/{readme.txt => readme.md}   | 138 +--
 .../{readme.txt => readme.md}                 |  85 +-
 .../ppc-ucp1020/{readme.txt => readme.md}     |  89 +-
 .../foundation-v8/{readme.txt => readme.md}   |  42 +-
 board/arm/fvp-ebbr/{readme.txt => readme.md}  |  98 +-
 board/armadeus/{readme.txt => readme.md}      |  69 +-
 .../arrow/avenger96/{readme.txt => readme.md} |  40 +-
 .../ast2500-evb/{readme.txt => readme.md}     |  90 +-
 .../ast2600-evb/{readme.txt => readme.md}     |  90 +-
 board/asus/tinker-s/{readme.txt => readme.md} |  39 +-
 board/asus/tinker/{readme.txt => readme.md}   |  39 +-
 board/atmel/{readme.txt => readme.md}         | 199 ++--
 .../rzboard_v2l/{readme.txt => readme.md}     |  51 +-
 .../{readme.txt => readme.md}                 |  25 +-
 .../{readme.txt => readme.md}                 |  25 +-
 .../{readme.txt => readme.md}                 |  25 +-
 .../beaglebone/{readme.txt => readme.md}      |  75 +-
 .../beagleboneai/{readme.txt => readme.md}    |  23 +-
 .../beagleboneai64/{readme.txt => readme.md}  |  23 +-
 .../beagleplay/{readme.txt => readme.md}      |  30 +-
 .../beaglev_fire/{README.txt => readme.md}    | 143 +--
 .../beagley-ai/{readme.txt => readme.md}      |  23 +-
 .../common/{readme.txt => readme.md}          |  15 +-
 .../northstar/{readme.txt => readme.md}       |  28 +-
 .../{readme.txt => readme.md}                 |  53 +-
 .../{readme.txt => readme.md}                 |  70 +-
 .../{readme.txt => readme.md}                 |  70 +-
 board/canaan/kd233/{readme.txt => readme.md}  |  12 +-
 .../chromebook/elm/{readme.txt => readme.md}  |  46 +-
 board/ci20/{readme.txt => readme.md}          |  33 +-
 .../{readme.txt => readme.md}                 | 107 +-
 .../coolpi-4b/{readme.txt => readme.md}       |  39 +-
 .../cubieboard1/{readme.txt => readme.md}     |  30 +-
 .../turris-omnia/{readme.txt => readme.md}    |  64 +-
 .../px30core/{readme.txt => readme.md}        |  34 +-
 .../roc-rk3399-pc/{readme.txt => readme.md}   |  24 +-
 .../imx23evk/{readme.txt => readme.md}        |  40 +-
 .../imx28evk/{readme.txt => readme.md}        |  47 +-
 .../imx51evk/{readme.txt => readme.md}        |  45 +-
 .../imx6-sabresd/{readme.txt => readme.md}    |  73 +-
 .../imx6sabre/{readme.txt => readme.md}       | 161 +--
 .../imx6slevk/{readme.txt => readme.md}       |   7 +-
 .../imx6sxsdb/{readme.txt => readme.md}       |   7 +-
 .../imx6ulevk/{readme.txt => readme.md}       |  55 +-
 .../imx6ull-evk/{readme.txt => readme.md}     |  59 +-
 .../imx6ullevk/{readme.txt => readme.md}      |  59 +-
 .../imx7dsdb/{readme.txt => readme.md}        |  45 +-
 .../imx8dxlevk/{readme.txt => readme.md}      |  75 +-
 .../imx8mm-evk/{readme.txt => readme.md}      |  23 +-
 .../imx8mmevk/{readme.txt => readme.md}       |  75 +-
 .../imx8mn-evk/{readme.txt => readme.md}      |  23 +-
 .../imx8mnevk/{readme.txt => readme.md}       |  81 +-
 .../imx8mp-evk/{readme.txt => readme.md}      |  23 +-
 .../imx8mpevk/{readme.txt => readme.md}       |  77 +-
 .../imx8mqevk/{readme.txt => readme.md}       |  82 +-
 .../imx8qmmek/{readme.txt => readme.md}       |  83 +-
 .../imx8qxpmek/{readme.txt => readme.md}      |  71 +-
 .../imx91evk/{readme.txt => readme.md}        |  85 +-
 .../imx91frdm/{readme.txt => readme.md}       |  54 +-
 .../imx93-evk/{readme.txt => readme.md}       |  23 +-
 .../imx93evk/{readme.txt => readme.md}        |  81 +-
 .../imx93frdm/{readme.txt => readme.md}       |  54 +-
 .../{readme.txt => readme.md}                 |  44 +-
 .../imxrt1050evk/{readme.txt => readme.md}    |  15 +-
 .../ls1028ardb/{readme.txt => readme.md}      | 102 +-
 .../ls1043a-rdb/{readme.txt => readme.md}     |  95 +-
 .../ls1046a-frwy/{readme.txt => readme.md}    | 106 +-
 .../ls1046a-rdb/{readme.txt => readme.md}     |  93 +-
 .../lx2160ardb/{readme.txt => readme.md}      | 111 ++-
 .../p1025twr/{readme.txt => readme.md}        |  17 +-
 .../t1040_t2080/{readme.txt => readme.md}     |  43 +-
 .../nanopi-neo-air/{readme.txt => readme.md}  | 103 +-
 .../nanopi-neo/{readme.txt => readme.md}      |  34 +-
 .../nanopi-r2s/{readme.txt => readme.md}      |  33 +-
 .../nanopi-r3s/{readme.txt => readme.md}      |  28 +-
 board/globalscale/espressobin/genimage.cfg    |   2 +-
 .../espressobin/{readme.txt => readme.md}     |  81 +-
 .../chiliboard/{readme.txt => readme.md}      |  53 +-
 .../grinn/liteboard/{readme.txt => readme.md} |  49 +-
 .../odroidc2/{readme.txt => readme.md}        |  71 +-
 board/hp/9000/{readme.txt => readme.md}       |  41 +-
 board/khadas/vim3/{readme.txt => readme.md}   | 105 +-
 board/kontron/bl-imx8mm/readme.md             |  86 ++
 board/kontron/bl-imx8mm/readme.txt            |  85 --
 .../smarc-sal28/{readme.txt => readme.md}     |  57 +-
 board/lego/ev3/{readme.txt => readme.md}      |  90 +-
 .../lafrite/{readme.txt => readme.md}         |  28 +-
 .../pcduino/{readme.txt => readme.md}         |  30 +-
 .../loongarch64-efi/{readme.txt => readme.md} |  36 +-
 .../pico-mini/{readme.txt => readme.md}       |  74 +-
 .../mangopi/mq1rdw2/{readme.txt => readme.md} |  25 +-
 board/mender/x86_64/{readme.txt => readme.md} |  63 +-
 .../mpfs_icicle/{README.txt => readme.md}     |  65 +-
 board/minnowboard/readme.md                   |  33 +
 board/minnowboard/readme.txt                  |  28 -
 board/nexbox/a95x/{readme.txt => readme.md}   |  30 +-
 board/nezha/{readme.txt => readme.md}         |  15 +-
 board/nvidia/bf3/{readme.txt => readme.md}    |  53 +-
 .../osd32mp1-brk/{readme.txt => readme.md}    |  34 +-
 board/octavo/osd32mp1-red/readme.md           |  37 +
 board/octavo/osd32mp1-red/readme.txt          |  37 -
 .../a10_olinuxino/{readme.txt => readme.md}   |  60 +-
 .../a13_olinuxino/{readme.txt => readme.md}   |  30 +-
 .../a20_olinuxino/{readme.txt => readme.md}   |  76 +-
 .../a33_olinuxino/{readme.txt => readme.md}   |  33 +-
 .../a64-olinuxino/{readme.txt => readme.md}   |  29 +-
 .../{readme.txt => readme.md}                 |  26 +-
 .../stmp1_olinuxino/{readme.txt => readme.md} |  54 +-
 board/olpc/{readme.txt => readme.md}          |  69 +-
 board/openblocks/a6/{readme.txt => readme.md} |  61 +-
 .../orangepi-5-plus/{readme.txt => readme.md} |  33 +-
 .../orangepi-lite/{readme.txt => readme.md}   |  23 +-
 .../orangepi-one/{readme.txt => readme.md}    |  23 +-
 .../{readme.txt => readme.md}                 |  23 +-
 .../orangepi-pc/{readme.txt => readme.md}     |  23 +-
 .../orangepi-pc2/{readme.txt => readme.md}    |  29 +-
 .../orangepi-r1/{readme.txt => readme.md}     |  23 +-
 .../{readme.txt => readme.md}                 |  25 +-
 .../{readme.txt => readme.md}                 |  29 +-
 .../orangepi-zero/{readme.txt => readme.md}   |  23 +-
 .../orangepi-zero2w/{readme.txt => readme.md} |  26 +-
 .../orangepi-zero3/{readme.txt => readme.md}  |  25 +-
 board/pc/readme.md                            |  84 ++
 board/pc/readme.txt                           |  74 --
 board/phyxbe/tess/{readme.txt => readme.md}   |  48 +-
 board/pine64/pine64/{readme.txt => readme.md} |  29 +-
 .../pine64/pinecube/{readme.txt => readme.md} |  25 +-
 .../rockpro64-ebbr/{readme.txt => readme.md}  | 100 +-
 .../rockpro64/{readme.txt => readme.md}       |  42 +-
 board/pine64/star64/{readme.txt => readme.md} |  20 +-
 .../debix-model-a/{readme.txt => readme.md}   |  70 +-
 .../aarch64-ebbr/{readme.txt => readme.md}    | 109 +-
 .../aarch64-sbsa/{readme.txt => readme.md}    |  39 +-
 board/qemu/aarch64-virt/readme.md             |   7 +
 board/qemu/aarch64-virt/readme.txt            |   5 -
 board/qemu/arm-ebbr/{readme.txt => readme.md} |  65 +-
 .../arm-versatile/{readme.txt => readme.md}   |   4 +-
 .../arm-vexpress-tz/{readme.txt => readme.md} | 126 ++-
 .../arm-vexpress/{readme.txt => readme.md}    |   4 +-
 .../qemu/hppa-b160l/{readme.txt => readme.md} |  37 +-
 .../{readme.txt => readme.md}                 |  35 +-
 .../m68k-mcf5208/{readme.txt => readme.md}    |   4 +-
 .../qemu/m68k-q800/{readme.txt => readme.md}  |   4 +-
 .../{readme.txt => readme.md}                 |   4 +-
 .../{readme.txt => readme.md}                 |   4 +-
 .../mips32r2-malta/{readme.txt => readme.md}  |   4 +-
 .../{readme.txt => readme.md}                 |   4 +-
 board/qemu/mips32r6-malta/readme.md           |   7 +
 board/qemu/mips32r6-malta/readme.txt          |   5 -
 board/qemu/mips32r6el-malta/readme.md         |   7 +
 board/qemu/mips32r6el-malta/readme.txt        |   5 -
 .../mips64-malta/{readme.txt => readme.md}    |   4 +-
 .../mips64el-malta/{readme.txt => readme.md}  |   4 +-
 board/qemu/mips64r6-malta/readme.md           |   7 +
 board/qemu/mips64r6-malta/readme.txt          |   5 -
 board/qemu/mips64r6el-malta/readme.md         |   7 +
 board/qemu/mips64r6el-malta/readme.txt        |   5 -
 board/qemu/or1k/{readme.txt => readme.md}     |   4 +-
 board/qemu/post-image.sh                      |   4 +-
 .../qemu/ppc-bamboo/{readme.txt => readme.md} |   0
 board/qemu/ppc-e500mc/readme.md               |   7 +
 .../ppc-g3beige/{readme.txt => readme.md}     |   4 +-
 board/qemu/ppc-mac99/readme.md                |   5 +
 board/qemu/ppc-mac99/readme.txt               |   3 -
 .../ppc-mpc8544ds/{readme.txt => readme.md}   |   4 +-
 .../readme.txt => ppc64-e5500/readme.md}      |   4 +-
 board/qemu/ppc64-e5500/readme.txt             |   5 -
 board/qemu/ppc64-pseries/readme.md            |   7 +
 board/qemu/ppc64-pseries/readme.txt           |   5 -
 .../{readme.txt => readme.md}                 |   2 +
 .../{readme.txt => readme.md}                 |   2 +
 .../{readme.txt => readme.md}                 |   0
 .../ppc64le-pseries/{readme.txt => readme.md} |   0
 board/qemu/riscv32-virt/readme.md             |   9 +
 board/qemu/riscv32-virt/readme.txt            |   7 -
 .../{readme.txt => readme.md}                 |  41 +-
 board/qemu/riscv64-virt/readme.md             |   9 +
 board/qemu/riscv64-virt/readme.txt            |   7 -
 board/qemu/s390x/readme.md                    |  10 +
 board/qemu/s390x/readme.txt                   |   8 -
 .../readme.txt => sh4-r2d/readme.md}          |   4 +-
 .../readme.txt => sh4eb-r2d/readme.md}        |   4 +-
 board/qemu/sparc-ss10/readme.md               |   7 +
 board/qemu/sparc-ss10/readme.txt              |   5 -
 board/qemu/sparc64-sun4u/readme.md            |   7 +
 board/qemu/sparc64-sun4u/readme.txt           |   5 -
 .../qemu/{x86_64/readme.txt => x86/readme.md} |   4 +-
 .../qemu/x86_64-efi/{readme.txt => readme.md} |  33 +-
 .../qemu/{x86/readme.txt => x86_64/readme.md} |   4 +-
 board/qemu/xtensa-lx60/readme.md              |   9 +
 board/qemu/xtensa-lx60/readme.txt             |   7 -
 board/radxa/rock4se/{readme.txt => readme.md} |  33 +-
 board/radxa/rock5b/{readme.txt => readme.md}  |  49 +-
 board/raspberrypi/{readme.txt => readme.md}   | 287 +++---
 board/seeed/stm32mp157c-odyssey/readme.md     |  38 +
 board/seeed/stm32mp157c-odyssey/readme.txt    |  38 -
 board/sheevaplug/{readme.txt => readme.md}    |  27 +-
 .../{readme.txt => readme.md}                 | 102 +-
 .../{readme.txt => readme.md}                 |  80 +-
 .../lichee_rv/{readme.txt => readme.md}       |  15 +-
 .../lichee_rv_dock/{readme.txt => readme.md}  |  31 +-
 .../licheepi_4a/{readme.txt => readme.md}     |  88 +-
 .../licheepi_nano/{readme.txt => readme.md}   |  67 +-
 .../licheepi_zero/{readme.txt => readme.md}   |  60 +-
 .../sipeed/maix-bit/{readme.txt => readme.md} |  24 +-
 .../maix-dock/{readme.txt => readme.md}       |  24 +-
 .../sipeed/maix-go/{readme.txt => readme.md}  |  24 +-
 .../maixduino/{readme.txt => readme.md}       |  24 +-
 .../clearfog/{readme.txt => readme.md}        |  42 +-
 .../clearfog_gt_8k/{readme.txt => readme.md}  |  46 +-
 .../macchiatobin/{readme.txt => readme.md}    |  50 +-
 .../mx6cubox/{readme.txt => readme.md}        |  14 +-
 .../{riscv64/readme.txt => riscv32/readme.md} |  28 +-
 .../{riscv32/readme.txt => riscv64/readme.md} |  27 +-
 .../stm32f429-disco/{readme.txt => readme.md} |  37 +-
 .../stm32f469-disco/{readme.txt => readme.md} |  42 +-
 .../{readme_xip.txt => readme_xip.md}         |  19 +-
 .../stm32f746-disco/{readme.txt => readme.md} |  28 +-
 .../stm32f769-disco/{readme.txt => readme.md} |  29 +-
 .../stm32h747-disco/{readme.txt => readme.md} |  29 +-
 .../stm32mp135f-dk/{readme.txt => readme.md}  |  36 +-
 .../stm32mp157a-dk1/{readme.txt => readme.md} |  38 +-
 .../stm32mp157c-dk2/{readme.txt => readme.md} |  38 +-
 board/synopsys/hsdk/{readme.txt => readme.md} |  28 +-
 board/synopsys/nsim/readme.md                 |  54 +
 board/synopsys/nsim/readme.txt                |  43 -
 .../imx6ulpico/{readme.txt => readme.md}      |  50 +-
 .../imx7dpico/{readme.txt => readme.md}       |  71 +-
 .../imx8mmpico/{readme.txt => readme.md}      |  72 +-
 .../{readme.txt => readme.md}                 |  25 +-
 board/ti/am574x-idk/{readme.txt => readme.md} |  25 +-
 board/ti/am62ax-sk/{readme.txt => readme.md}  |  21 +-
 board/ti/am62px-sk/{readme.txt => readme.md}  |  21 +-
 board/ti/am62x-sk/{readme.txt => readme.md}   |  31 +-
 board/ti/am64x-sk/{readme.txt => readme.md}   |  31 +-
 board/ti/tda4vm-sk/{readme.txt => readme.md}  |  23 +-
 board/udoo/mx6qdl/{readme.txt => readme.md}   |  14 +-
 board/udoo/neo/{readme.txt => readme.md}      |  53 +-
 board/uevm5432/{readme.txt => readme.md}      |  33 +-
 board/versal/{readme.txt => readme.md}        | 115 ++-
 board/versal2/{readme.txt => readme.md}       | 202 ++--
 board/visionfive/{readme.txt => readme.md}    |  20 +-
 board/visionfive2/{readme.txt => readme.md}   |  41 +-
 board/wandboard/{readme.txt => readme.md}     |  10 +-
 board/warp7/{readme.txt => readme.md}         |  63 +-
 board/zynq/{readme.txt => readme.md}          |  98 +-
 board/zynqmp/kria/{readme.txt => readme.md}   | 102 +-
 board/zynqmp/{readme.txt => readme.md}        | 111 ++-
 docs/manual/_static/buildroot.css             |   4 +
 ...d-support.adoc => adding-board-support.md} |  62 +-
 ...iidoc.adoc => adding-packages-asciidoc.md} |  98 +-
 ...ools.adoc => adding-packages-autotools.md} | 113 ++-
 ...es-cargo.adoc => adding-packages-cargo.md} |  71 +-
 ...es-cmake.adoc => adding-packages-cmake.md} | 110 ++-
 ...ion.adoc => adding-packages-conclusion.md} |   8 +-
 ...tory.adoc => adding-packages-directory.md} | 800 ++++++++-------
 ...eneric.adoc => adding-packages-generic.md} | 743 +++++++-------
 docs/manual/adding-packages-gettext.adoc      |  62 --
 docs/manual/adding-packages-gettext.md        |  59 ++
 ...-golang.adoc => adding-packages-golang.md} | 121 ++-
 ...ages-hare.adoc => adding-packages-hare.md} |  63 +-
 ...es-hooks.adoc => adding-packages-hooks.md} | 106 +-
 ...config.adoc => adding-packages-kconfig.md} |  63 +-
 ....adoc => adding-packages-kernel-module.md} |  97 +-
 ...dding-packages-linux-kernel-spec-infra.md} | 124 +--
 ...rocks.adoc => adding-packages-luarocks.md} |  75 +-
 ...es-meson.adoc => adding-packages-meson.md} | 103 +-
 ...ages-perl.adoc => adding-packages-perl.md} |  88 +-
 ...-python.adoc => adding-packages-python.md} | 197 ++--
 ...es-qmake.adoc => adding-packages-qmake.md} |  65 +-
 ...es-rebar.adoc => adding-packages-rebar.md} |  95 +-
 ...ages-tips.adoc => adding-packages-tips.md} | 245 ++---
 ...irtual.adoc => adding-packages-virtual.md} | 121 ++-
 ...ckages-waf.adoc => adding-packages-waf.md} |  61 +-
 docs/manual/adding-packages.adoc              |  60 --
 docs/manual/adding-packages.md                |  39 +
 docs/manual/advanced.adoc                     |  16 -
 docs/manual/advanced.md                       |  11 +
 docs/manual/appendix.adoc                     |   6 -
 ...ond-buildroot.adoc => beyond-buildroot.md} |  53 +-
 ...{ccache-support.adoc => ccache-support.md} |  48 +-
 .../{common-usage.adoc => common-usage.md}    | 402 ++++----
 docs/manual/conf.py                           | 390 ++++++++
 docs/manual/configure-other-components.adoc   |  60 --
 docs/manual/configure-other-components.md     |  54 +
 docs/manual/{configure.adoc => configure.md}  | 497 +++++-----
 .../manual/{contribute.adoc => contribute.md} | 541 +++++-----
 ...ration.adoc => customize-configuration.md} |  68 +-
 ... => customize-device-permission-tables.md} |  28 +-
 ....adoc => customize-directory-structure.md} |  52 +-
 ...utside-br.adoc => customize-outside-br.md} | 262 ++---
 ...ze-packages.adoc => customize-packages.md} |  58 +-
 ...mize-patches.adoc => customize-patches.md} |  87 +-
 ...ost-image.adoc => customize-post-image.md} |  30 +-
 docs/manual/customize-quick-guide.adoc        |  66 --
 docs/manual/customize-quick-guide.md          |  87 ++
 docs/manual/customize-rootfs.adoc             | 168 ----
 docs/manual/customize-rootfs.md               | 179 ++++
 docs/manual/customize-users-tables.adoc       |  18 -
 docs/manual/customize-users-tables.md         |  16 +
 docs/manual/{customize.adoc => customize.md}  |  88 +-
 docs/manual/debugging-buildroot.adoc          |  44 -
 docs/manual/debugging-buildroot.md            |  55 ++
 .../manual/{developers.adoc => developers.md} |  38 +-
 docs/manual/download-infra.adoc               |   8 -
 docs/manual/download-infra.md                 |   5 +
 ...oad-location.adoc => download-location.md} |  25 +-
 docs/manual/faq-troubleshooting.adoc          | 273 ------
 docs/manual/faq-troubleshooting.md            | 289 ++++++
 docs/manual/{getting.adoc => getting.md}      |  20 +-
 ...root-works.adoc => how-buildroot-works.md} |  46 +-
 docs/manual/index.md                          |  55 ++
 ...c => integration-configurable-packages.md} |  12 +-
 ...rt.adoc => integration-selinux-support.md} |  86 +-
 ...on-systemd.adoc => integration-systemd.md} |  20 +-
 .../{integration.adoc => integration.md}      |  19 +-
 .../{introduction.adoc => introduction.md}    |  13 +-
 docs/manual/known-issues.adoc                 |  11 -
 docs/manual/known-issues.md                   |   8 +
 .../{legal-notice.adoc => legal-notice.md}    |  78 +-
 docs/manual/{make-tips.adoc => make-tips.md}  | 112 ++-
 ...{makedev-syntax.adoc => makedev-syntax.md} | 105 +-
 ...eusers-syntax.adoc => makeusers-syntax.md} | 147 +--
 docs/manual/manual.adoc                       |  75 --
 docs/manual/manual.mk                         |  55 +-
 docs/manual/{migrating.adoc => migrating.md}  | 268 ++---
 docs/manual/package-make-target.adoc          | 100 --
 docs/manual/package-make-target.md            | 106 ++
 .../{patch-policy.adoc => patch-policy.md}    | 145 +--
 docs/manual/prerequisite.adoc                 | 103 --
 docs/manual/prerequisite.md                   | 140 +++
 .../manual/{quickstart.adoc => quickstart.md} |  90 +-
 ...g-packages.adoc => rebuilding-packages.md} | 163 ++-
 ...ngineering.adoc => release-engineering.md} |  33 +-
 docs/manual/requirements.txt                  |   3 +
 docs/manual/resources.adoc                    |  71 --
 docs/manual/resources.md                      |  69 ++
 ...ugger.adoc => using-buildroot-debugger.md} |  41 +-
 ...nt.adoc => using-buildroot-development.md} | 105 +-
 ...hain.adoc => using-buildroot-toolchain.md} |  41 +-
 docs/manual/writing-rules.adoc                | 239 -----
 docs/manual/writing-rules.md                  | 234 +++++
 support/dependencies/check-host-asciidoc.sh   |   2 +-
 utils/docs-to-markdown                        | 928 ++++++++++++++++++
 353 files changed, 12427 insertions(+), 9997 deletions(-)
 create mode 100644 .readthedocs.yaml
 rename board/aarch64-efi/{readme.txt => readme.md} (57%)
 rename board/acmesystems/acqua-a5/{readme.txt => readme.md} (72%)
 rename board/acmesystems/arietta-g25/{readme.txt => readme.md} (78%)
 rename board/altera/agilex5/{readme.txt => readme.md} (60%)
 rename board/amarula/vyasa/{readme.txt => readme.md} (53%)
 rename board/andes/ae350/{readme.txt => readme.md} (32%)
 rename board/arcturus/aarch64-ucls1012a/{readme.txt => readme.md} (38%)
 rename board/arcturus/ppc-ucp1020/{readme.txt => readme.md} (30%)
 rename board/arm/foundation-v8/{readme.txt => readme.md} (45%)
 rename board/arm/fvp-ebbr/{readme.txt => readme.md} (45%)
 rename board/armadeus/{readme.txt => readme.md} (54%)
 rename board/arrow/avenger96/{readme.txt => readme.md} (34%)
 rename board/aspeed/ast2500-evb/{readme.txt => readme.md} (41%)
 rename board/aspeed/ast2600-evb/{readme.txt => readme.md} (41%)
 rename board/asus/tinker-s/{readme.txt => readme.md} (59%)
 rename board/asus/tinker/{readme.txt => readme.md} (60%)
 rename board/atmel/{readme.txt => readme.md} (53%)
 rename board/avnet/rzboard_v2l/{readme.txt => readme.md} (65%)
 rename board/bananapi/bananapi-m2-berry/{readme.txt => readme.md} (70%)
 rename board/bananapi/bananapi-m2-ultra/{readme.txt => readme.md} (71%)
 rename board/bananapi/bananapi-m2-zero/{readme.txt => readme.md} (73%)
 rename board/beagleboard/beaglebone/{readme.txt => readme.md} (54%)
 rename board/beagleboard/beagleboneai/{readme.txt => readme.md} (63%)
 rename board/beagleboard/beagleboneai64/{readme.txt => readme.md} (70%)
 rename board/beagleboard/beagleplay/{readme.txt => readme.md} (69%)
 rename board/beagleboard/beaglev_fire/{README.txt => readme.md} (40%)
 rename board/beagleboard/beagley-ai/{readme.txt => readme.md} (70%)
 rename board/boundarydevices/common/{readme.txt => readme.md} (86%)
 rename board/broadcom/northstar/{readme.txt => readme.md} (71%)
 rename board/bsh/imx6ulz-bsh-smm-m2/{readme.txt => readme.md} (68%)
 rename board/bsh/imx8mn-bsh-smm-s2-pro/{readme.txt => readme.md} (55%)
 rename board/bsh/imx8mn-bsh-smm-s2/{readme.txt => readme.md} (60%)
 rename board/canaan/kd233/{readme.txt => readme.md} (97%)
 rename board/chromebook/elm/{readme.txt => readme.md} (61%)
 rename board/ci20/{readme.txt => readme.md} (66%)
 rename board/compulab/iot-gate-imx8-ebbr/{readme.txt => readme.md} (58%)
 rename board/coolpi/coolpi-4b/{readme.txt => readme.md} (68%)
 rename board/cubietech/cubieboard1/{readme.txt => readme.md} (51%)
 rename board/cznic/turris-omnia/{readme.txt => readme.md} (74%)
 rename board/engicam/px30core/{readme.txt => readme.md} (66%)
 rename board/firefly/roc-rk3399-pc/{readme.txt => readme.md} (53%)
 rename board/freescale/imx23evk/{readme.txt => readme.md} (58%)
 rename board/freescale/imx28evk/{readme.txt => readme.md} (61%)
 rename board/freescale/imx51evk/{readme.txt => readme.md} (62%)
 rename board/freescale/imx6-sabresd/{readme.txt => readme.md} (69%)
 rename board/freescale/imx6sabre/{readme.txt => readme.md} (54%)
 rename board/freescale/imx6slevk/{readme.txt => readme.md} (86%)
 rename board/freescale/imx6sxsdb/{readme.txt => readme.md} (86%)
 rename board/freescale/imx6ulevk/{readme.txt => readme.md} (67%)
 rename board/freescale/imx6ull-evk/{readme.txt => readme.md} (60%)
 rename board/freescale/imx6ullevk/{readme.txt => readme.md} (59%)
 rename board/freescale/imx7dsdb/{readme.txt => readme.md} (62%)
 rename board/freescale/imx8dxlevk/{readme.txt => readme.md} (49%)
 rename board/freescale/imx8mm-evk/{readme.txt => readme.md} (64%)
 rename board/freescale/imx8mmevk/{readme.txt => readme.md} (50%)
 rename board/freescale/imx8mn-evk/{readme.txt => readme.md} (62%)
 rename board/freescale/imx8mnevk/{readme.txt => readme.md} (46%)
 rename board/freescale/imx8mp-evk/{readme.txt => readme.md} (63%)
 rename board/freescale/imx8mpevk/{readme.txt => readme.md} (50%)
 rename board/freescale/imx8mqevk/{readme.txt => readme.md} (59%)
 rename board/freescale/imx8qmmek/{readme.txt => readme.md} (42%)
 rename board/freescale/imx8qxpmek/{readme.txt => readme.md} (51%)
 rename board/freescale/imx91evk/{readme.txt => readme.md} (53%)
 rename board/freescale/imx91frdm/{readme.txt => readme.md} (67%)
 rename board/freescale/imx93-evk/{readme.txt => readme.md} (64%)
 rename board/freescale/imx93evk/{readme.txt => readme.md} (54%)
 rename board/freescale/imx93frdm/{readme.txt => readme.md} (67%)
 rename board/freescale/imx95-15x15-frdm/{readme.txt => readme.md} (69%)
 rename board/freescale/imxrt1050evk/{readme.txt => readme.md} (80%)
 rename board/freescale/ls1028ardb/{readme.txt => readme.md} (57%)
 rename board/freescale/ls1043a-rdb/{readme.txt => readme.md} (60%)
 rename board/freescale/ls1046a-frwy/{readme.txt => readme.md} (59%)
 rename board/freescale/ls1046a-rdb/{readme.txt => readme.md} (60%)
 rename board/freescale/lx2160ardb/{readme.txt => readme.md} (68%)
 rename board/freescale/p1025twr/{readme.txt => readme.md} (64%)
 rename board/freescale/t1040_t2080/{readme.txt => readme.md} (43%)
 rename board/friendlyarm/nanopi-neo-air/{readme.txt => readme.md} (30%)
 rename board/friendlyarm/nanopi-neo/{readme.txt => readme.md} (63%)
 rename board/friendlyarm/nanopi-r2s/{readme.txt => readme.md} (72%)
 rename board/friendlyarm/nanopi-r3s/{readme.txt => readme.md} (64%)
 rename board/globalscale/espressobin/{readme.txt => readme.md} (58%)
 rename board/grinn/chiliboard/{readme.txt => readme.md} (42%)
 rename board/grinn/liteboard/{readme.txt => readme.md} (43%)
 rename board/hardkernel/odroidc2/{readme.txt => readme.md} (53%)
 rename board/hp/9000/{readme.txt => readme.md} (68%)
 rename board/khadas/vim3/{readme.txt => readme.md} (35%)
 create mode 100644 board/kontron/bl-imx8mm/readme.md
 delete mode 100644 board/kontron/bl-imx8mm/readme.txt
 rename board/kontron/smarc-sal28/{readme.txt => readme.md} (77%)
 rename board/lego/ev3/{readme.txt => readme.md} (61%)
 rename board/librecomputer/lafrite/{readme.txt => readme.md} (70%)
 rename board/linksprite/pcduino/{readme.txt => readme.md} (69%)
 rename board/loongarch64-efi/{readme.txt => readme.md} (54%)
 rename board/luckfox/pico-mini/{readme.txt => readme.md} (73%)
 rename board/mangopi/mq1rdw2/{readme.txt => readme.md} (77%)
 rename board/mender/x86_64/{readme.txt => readme.md} (39%)
 rename board/microchip/mpfs_icicle/{README.txt => readme.md} (55%)
 create mode 100644 board/minnowboard/readme.md
 delete mode 100644 board/minnowboard/readme.txt
 rename board/nexbox/a95x/{readme.txt => readme.md} (74%)
 rename board/nezha/{readme.txt => readme.md} (72%)
 rename board/nvidia/bf3/{readme.txt => readme.md} (58%)
 rename board/octavo/osd32mp1-brk/{readme.txt => readme.md} (33%)
 create mode 100644 board/octavo/osd32mp1-red/readme.md
 delete mode 100644 board/octavo/osd32mp1-red/readme.txt
 rename board/olimex/a10_olinuxino/{readme.txt => readme.md} (42%)
 rename board/olimex/a13_olinuxino/{readme.txt => readme.md} (61%)
 rename board/olimex/a20_olinuxino/{readme.txt => readme.md} (41%)
 rename board/olimex/a33_olinuxino/{readme.txt => readme.md} (60%)
 rename board/olimex/a64-olinuxino/{readme.txt => readme.md} (64%)
 rename board/olimex/imx233_olinuxino/{readme.txt => readme.md} (60%)
 rename board/olimex/stmp1_olinuxino/{readme.txt => readme.md} (47%)
 rename board/olpc/{readme.txt => readme.md} (66%)
 rename board/openblocks/a6/{readme.txt => readme.md} (50%)
 rename board/orangepi/orangepi-5-plus/{readme.txt => readme.md} (69%)
 rename board/orangepi/orangepi-lite/{readme.txt => readme.md} (69%)
 rename board/orangepi/orangepi-one/{readme.txt => readme.md} (69%)
 rename board/orangepi/orangepi-pc-plus/{readme.txt => readme.md} (69%)
 rename board/orangepi/orangepi-pc/{readme.txt => readme.md} (69%)
 rename board/orangepi/orangepi-pc2/{readme.txt => readme.md} (63%)
 rename board/orangepi/orangepi-r1/{readme.txt => readme.md} (69%)
 rename board/orangepi/orangepi-zero-plus/{readme.txt => readme.md} (66%)
 rename board/orangepi/orangepi-zero-plus2/{readme.txt => readme.md} (61%)
 rename board/orangepi/orangepi-zero/{readme.txt => readme.md} (69%)
 rename board/orangepi/orangepi-zero2w/{readme.txt => readme.md} (63%)
 rename board/orangepi/orangepi-zero3/{readme.txt => readme.md} (67%)
 create mode 100644 board/pc/readme.md
 delete mode 100644 board/pc/readme.txt
 rename board/phyxbe/tess/{readme.txt => readme.md} (71%)
 rename board/pine64/pine64/{readme.txt => readme.md} (67%)
 rename board/pine64/pinecube/{readme.txt => readme.md} (61%)
 rename board/pine64/rockpro64-ebbr/{readme.txt => readme.md} (54%)
 rename board/pine64/rockpro64/{readme.txt => readme.md} (66%)
 rename board/pine64/star64/{readme.txt => readme.md} (64%)
 rename board/polyhex/debix-model-a/{readme.txt => readme.md} (68%)
 rename board/qemu/aarch64-ebbr/{readme.txt => readme.md} (44%)
 rename board/qemu/aarch64-sbsa/{readme.txt => readme.md} (49%)
 create mode 100644 board/qemu/aarch64-virt/readme.md
 delete mode 100644 board/qemu/aarch64-virt/readme.txt
 rename board/qemu/arm-ebbr/{readme.txt => readme.md} (49%)
 rename board/qemu/arm-versatile/{readme.txt => readme.md} (30%)
 rename board/qemu/arm-vexpress-tz/{readme.txt => readme.md} (56%)
 rename board/qemu/arm-vexpress/{readme.txt => readme.md} (44%)
 rename board/qemu/hppa-b160l/{readme.txt => readme.md} (34%)
 rename board/qemu/loongarch64-virt-efi/{readme.txt => readme.md} (48%)
 rename board/qemu/m68k-mcf5208/{readme.txt => readme.md} (42%)
 rename board/qemu/m68k-q800/{readme.txt => readme.md} (31%)
 rename board/qemu/microblazebe-mmu/{readme.txt => readme.md} (40%)
 rename board/qemu/microblazeel-mmu/{readme.txt => readme.md} (37%)
 rename board/qemu/mips32r2-malta/{readme.txt => readme.md} (43%)
 rename board/qemu/mips32r2el-malta/{readme.txt => readme.md} (42%)
 create mode 100644 board/qemu/mips32r6-malta/readme.md
 delete mode 100644 board/qemu/mips32r6-malta/readme.txt
 create mode 100644 board/qemu/mips32r6el-malta/readme.md
 delete mode 100644 board/qemu/mips32r6el-malta/readme.txt
 rename board/qemu/mips64-malta/{readme.txt => readme.md} (40%)
 rename board/qemu/mips64el-malta/{readme.txt => readme.md} (40%)
 create mode 100644 board/qemu/mips64r6-malta/readme.md
 delete mode 100644 board/qemu/mips64r6-malta/readme.txt
 create mode 100644 board/qemu/mips64r6el-malta/readme.md
 delete mode 100644 board/qemu/mips64r6el-malta/readme.txt
 rename board/qemu/or1k/{readme.txt => readme.md} (50%)
 rename board/qemu/ppc-bamboo/{readme.txt => readme.md} (100%)
 create mode 100644 board/qemu/ppc-e500mc/readme.md
 rename board/qemu/ppc-g3beige/{readme.txt => readme.md} (35%)
 create mode 100644 board/qemu/ppc-mac99/readme.md
 delete mode 100644 board/qemu/ppc-mac99/readme.txt
 rename board/qemu/ppc-mpc8544ds/{readme.txt => readme.md} (38%)
 rename board/qemu/{ppc-e500mc/readme.txt => ppc64-e5500/readme.md} (74%)
 delete mode 100644 board/qemu/ppc64-e5500/readme.txt
 create mode 100644 board/qemu/ppc64-pseries/readme.md
 delete mode 100644 board/qemu/ppc64-pseries/readme.txt
 rename board/qemu/ppc64le-powernv10/{readme.txt => readme.md} (98%)
 rename board/qemu/ppc64le-powernv11/{readme.txt => readme.md} (98%)
 rename board/qemu/ppc64le-powernv8/{readme.txt => readme.md} (100%)
 rename board/qemu/ppc64le-pseries/{readme.txt => readme.md} (100%)
 create mode 100644 board/qemu/riscv32-virt/readme.md
 delete mode 100644 board/qemu/riscv32-virt/readme.txt
 rename board/qemu/riscv64-virt-efi/{readme.txt => readme.md} (42%)
 create mode 100644 board/qemu/riscv64-virt/readme.md
 delete mode 100644 board/qemu/riscv64-virt/readme.txt
 create mode 100644 board/qemu/s390x/readme.md
 delete mode 100644 board/qemu/s390x/readme.txt
 rename board/qemu/{sh4eb-r2d/readme.txt => sh4-r2d/readme.md} (33%)
 rename board/qemu/{sh4-r2d/readme.txt => sh4eb-r2d/readme.md} (64%)
 create mode 100644 board/qemu/sparc-ss10/readme.md
 delete mode 100644 board/qemu/sparc-ss10/readme.txt
 create mode 100644 board/qemu/sparc64-sun4u/readme.md
 delete mode 100644 board/qemu/sparc64-sun4u/readme.txt
 rename board/qemu/{x86_64/readme.txt => x86/readme.md} (36%)
 rename board/qemu/x86_64-efi/{readme.txt => readme.md} (35%)
 rename board/qemu/{x86/readme.txt => x86_64/readme.md} (68%)
 create mode 100644 board/qemu/xtensa-lx60/readme.md
 delete mode 100644 board/qemu/xtensa-lx60/readme.txt
 rename board/radxa/rock4se/{readme.txt => readme.md} (61%)
 rename board/radxa/rock5b/{readme.txt => readme.md} (58%)
 rename board/raspberrypi/{readme.txt => readme.md} (38%)
 create mode 100644 board/seeed/stm32mp157c-odyssey/readme.md
 delete mode 100644 board/seeed/stm32mp157c-odyssey/readme.txt
 rename board/sheevaplug/{readme.txt => readme.md} (56%)
 rename board/sifive/hifive-unleashed/{readme.txt => readme.md} (70%)
 rename board/sifive/hifive-unmatched/{readme.txt => readme.md} (71%)
 rename board/sipeed/lichee_rv/{readme.txt => readme.md} (80%)
 rename board/sipeed/lichee_rv_dock/{readme.txt => readme.md} (72%)
 rename board/sipeed/licheepi_4a/{readme.txt => readme.md} (55%)
 rename board/sipeed/licheepi_nano/{readme.txt => readme.md} (66%)
 rename board/sipeed/licheepi_zero/{readme.txt => readme.md} (56%)
 rename board/sipeed/maix-bit/{readme.txt => readme.md} (97%)
 rename board/sipeed/maix-dock/{readme.txt => readme.md} (97%)
 rename board/sipeed/maix-go/{readme.txt => readme.md} (97%)
 rename board/sipeed/maixduino/{readme.txt => readme.md} (97%)
 rename board/solidrun/clearfog/{readme.txt => readme.md} (65%)
 rename board/solidrun/clearfog_gt_8k/{readme.txt => readme.md} (72%)
 rename board/solidrun/macchiatobin/{readme.txt => readme.md} (70%)
 rename board/solidrun/mx6cubox/{readme.txt => readme.md} (50%)
 rename board/spike/{riscv64/readme.txt => riscv32/readme.md} (49%)
 rename board/spike/{riscv32/readme.txt => riscv64/readme.md} (48%)
 rename board/stmicroelectronics/stm32f429-disco/{readme.txt => readme.md} (44%)
 rename board/stmicroelectronics/stm32f469-disco/{readme.txt => readme.md} (56%)
 rename board/stmicroelectronics/stm32f469-disco/{readme_xip.txt => readme_xip.md} (66%)
 rename board/stmicroelectronics/stm32f746-disco/{readme.txt => readme.md} (56%)
 rename board/stmicroelectronics/stm32f769-disco/{readme.txt => readme.md} (56%)
 rename board/stmicroelectronics/stm32h747-disco/{readme.txt => readme.md} (56%)
 rename board/stmicroelectronics/stm32mp135f-dk/{readme.txt => readme.md} (31%)
 rename board/stmicroelectronics/stm32mp157a-dk1/{readme.txt => readme.md} (30%)
 rename board/stmicroelectronics/stm32mp157c-dk2/{readme.txt => readme.md} (30%)
 rename board/synopsys/hsdk/{readme.txt => readme.md} (67%)
 create mode 100644 board/synopsys/nsim/readme.md
 delete mode 100644 board/synopsys/nsim/readme.txt
 rename board/technexion/imx6ulpico/{readme.txt => readme.md} (68%)
 rename board/technexion/imx7dpico/{readme.txt => readme.md} (80%)
 rename board/technexion/imx8mmpico/{readme.txt => readme.md} (68%)
 rename board/terasic/de10nano_cyclone5/{readme.txt => readme.md} (64%)
 rename board/ti/am574x-idk/{readme.txt => readme.md} (52%)
 rename board/ti/am62ax-sk/{readme.txt => readme.md} (79%)
 rename board/ti/am62px-sk/{readme.txt => readme.md} (79%)
 rename board/ti/am62x-sk/{readme.txt => readme.md} (60%)
 rename board/ti/am64x-sk/{readme.txt => readme.md} (60%)
 rename board/ti/tda4vm-sk/{readme.txt => readme.md} (67%)
 rename board/udoo/mx6qdl/{readme.txt => readme.md} (61%)
 rename board/udoo/neo/{readme.txt => readme.md} (58%)
 rename board/uevm5432/{readme.txt => readme.md} (70%)
 rename board/versal/{readme.txt => readme.md} (46%)
 rename board/versal2/{readme.txt => readme.md} (49%)
 rename board/visionfive/{readme.txt => readme.md} (62%)
 rename board/visionfive2/{readme.txt => readme.md} (49%)
 rename board/wandboard/{readme.txt => readme.md} (74%)
 rename board/warp7/{readme.txt => readme.md} (75%)
 rename board/zynq/{readme.txt => readme.md} (45%)
 rename board/zynqmp/kria/{readme.txt => readme.md} (53%)
 rename board/zynqmp/{readme.txt => readme.md} (59%)
 create mode 100644 docs/manual/_static/buildroot.css
 rename docs/manual/{adding-board-support.adoc => adding-board-support.md} (55%)
 rename docs/manual/{adding-packages-asciidoc.adoc => adding-packages-asciidoc.md} (58%)
 rename docs/manual/{adding-packages-autotools.adoc => adding-packages-autotools.md} (60%)
 rename docs/manual/{adding-packages-cargo.adoc => adding-packages-cargo.md} (58%)
 rename docs/manual/{adding-packages-cmake.adoc => adding-packages-cmake.md} (59%)
 rename docs/manual/{adding-packages-conclusion.adoc => adding-packages-conclusion.md} (77%)
 rename docs/manual/{adding-packages-directory.adoc => adding-packages-directory.md} (43%)
 rename docs/manual/{adding-packages-generic.adoc => adding-packages-generic.md} (41%)
 delete mode 100644 docs/manual/adding-packages-gettext.adoc
 create mode 100644 docs/manual/adding-packages-gettext.md
 rename docs/manual/{adding-packages-golang.adoc => adding-packages-golang.md} (42%)
 rename docs/manual/{adding-packages-hare.adoc => adding-packages-hare.md} (50%)
 rename docs/manual/{adding-packages-hooks.adoc => adding-packages-hooks.md} (40%)
 rename docs/manual/{adding-packages-kconfig.adoc => adding-packages-kconfig.md} (59%)
 rename docs/manual/{adding-packages-kernel-module.adoc => adding-packages-kernel-module.md} (60%)
 rename docs/manual/{adding-packages-linux-kernel-spec-infra.adoc => adding-packages-linux-kernel-spec-infra.md} (53%)
 rename docs/manual/{adding-packages-luarocks.adoc => adding-packages-luarocks.md} (51%)
 rename docs/manual/{adding-packages-meson.adoc => adding-packages-meson.md} (48%)
 rename docs/manual/{adding-packages-perl.adoc => adding-packages-perl.md} (53%)
 rename docs/manual/{adding-packages-python.adoc => adding-packages-python.md} (48%)
 rename docs/manual/{adding-packages-qmake.adoc => adding-packages-qmake.md} (45%)
 rename docs/manual/{adding-packages-rebar.adoc => adding-packages-rebar.md} (44%)
 rename docs/manual/{adding-packages-tips.adoc => adding-packages-tips.md} (63%)
 rename docs/manual/{adding-packages-virtual.adoc => adding-packages-virtual.md} (42%)
 rename docs/manual/{adding-packages-waf.adoc => adding-packages-waf.md} (49%)
 delete mode 100644 docs/manual/adding-packages.adoc
 create mode 100644 docs/manual/adding-packages.md
 delete mode 100644 docs/manual/advanced.adoc
 create mode 100644 docs/manual/advanced.md
 delete mode 100644 docs/manual/appendix.adoc
 rename docs/manual/{beyond-buildroot.adoc => beyond-buildroot.md} (51%)
 rename docs/manual/{ccache-support.adoc => ccache-support.md} (58%)
 rename docs/manual/{common-usage.adoc => common-usage.md} (51%)
 create mode 100644 docs/manual/conf.py
 delete mode 100644 docs/manual/configure-other-components.adoc
 create mode 100644 docs/manual/configure-other-components.md
 rename docs/manual/{configure.adoc => configure.md} (32%)
 rename docs/manual/{contribute.adoc => contribute.md} (61%)
 rename docs/manual/{customize-configuration.adoc => customize-configuration.md} (40%)
 rename docs/manual/{customize-device-permission-tables.adoc => customize-device-permission-tables.md} (40%)
 rename docs/manual/{customize-directory-structure.adoc => customize-directory-structure.md} (81%)
 rename docs/manual/{customize-outside-br.adoc => customize-outside-br.md} (67%)
 rename docs/manual/{customize-packages.adoc => customize-packages.md} (35%)
 rename docs/manual/{customize-patches.adoc => customize-patches.md} (41%)
 rename docs/manual/{customize-post-image.adoc => customize-post-image.md} (56%)
 delete mode 100644 docs/manual/customize-quick-guide.adoc
 create mode 100644 docs/manual/customize-quick-guide.md
 delete mode 100644 docs/manual/customize-rootfs.adoc
 create mode 100644 docs/manual/customize-rootfs.md
 delete mode 100644 docs/manual/customize-users-tables.adoc
 create mode 100644 docs/manual/customize-users-tables.md
 rename docs/manual/{customize.adoc => customize.md} (35%)
 delete mode 100644 docs/manual/debugging-buildroot.adoc
 create mode 100644 docs/manual/debugging-buildroot.md
 rename docs/manual/{developers.adoc => developers.md} (51%)
 delete mode 100644 docs/manual/download-infra.adoc
 create mode 100644 docs/manual/download-infra.md
 rename docs/manual/{download-location.adoc => download-location.md} (48%)
 delete mode 100644 docs/manual/faq-troubleshooting.adoc
 create mode 100644 docs/manual/faq-troubleshooting.md
 rename docs/manual/{getting.adoc => getting.md} (71%)
 rename docs/manual/{how-buildroot-works.adoc => how-buildroot-works.md} (56%)
 create mode 100644 docs/manual/index.md
 rename docs/manual/{integration-configurable-packages.adoc => integration-configurable-packages.md} (69%)
 rename docs/manual/{integration-selinux-support.adoc => integration-selinux-support.md} (34%)
 rename docs/manual/{integration-systemd.adoc => integration-systemd.md} (67%)
 rename docs/manual/{integration.adoc => integration.md} (30%)
 rename docs/manual/{introduction.adoc => introduction.md} (83%)
 delete mode 100644 docs/manual/known-issues.adoc
 create mode 100644 docs/manual/known-issues.md
 rename docs/manual/{legal-notice.adoc => legal-notice.md} (69%)
 rename docs/manual/{make-tips.adoc => make-tips.md} (61%)
 rename docs/manual/{makedev-syntax.adoc => makedev-syntax.md} (49%)
 rename docs/manual/{makeusers-syntax.adoc => makeusers-syntax.md} (31%)
 delete mode 100644 docs/manual/manual.adoc
 rename docs/manual/{migrating.adoc => migrating.md} (55%)
 delete mode 100644 docs/manual/package-make-target.adoc
 create mode 100644 docs/manual/package-make-target.md
 rename docs/manual/{patch-policy.adoc => patch-policy.md} (60%)
 delete mode 100644 docs/manual/prerequisite.adoc
 create mode 100644 docs/manual/prerequisite.md
 rename docs/manual/{quickstart.adoc => quickstart.md} (61%)
 rename docs/manual/{rebuilding-packages.adoc => rebuilding-packages.md} (34%)
 rename docs/manual/{release-engineering.adoc => release-engineering.md} (47%)
 create mode 100644 docs/manual/requirements.txt
 delete mode 100644 docs/manual/resources.adoc
 create mode 100644 docs/manual/resources.md
 rename docs/manual/{using-buildroot-debugger.adoc => using-buildroot-debugger.md} (53%)
 rename docs/manual/{using-buildroot-development.adoc => using-buildroot-development.md} (49%)
 rename docs/manual/{using-buildroot-toolchain.adoc => using-buildroot-toolchain.md} (49%)
 delete mode 100644 docs/manual/writing-rules.adoc
 create mode 100644 docs/manual/writing-rules.md
 create mode 100755 utils/docs-to-markdown

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
