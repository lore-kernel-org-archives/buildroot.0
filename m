Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5CD606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 16:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GB5TnIbg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhQRSPqn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB4CA808D8;
	Sun, 27 Dec 2026 16:34:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZdjtthBFSO9T; Sun, 27 Dec 2026 16:34:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DDB79808AC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798389275;
	b=SCDbt7Mzsrx0skyHtnvttDnUl4IDnNydfqivozQyw6jbO1MCn7YIGs5VGis3YhajEnsn
	 mK5hwHFpSyTx2/i3K/6uZgXXlIOtlCFZl5qW2ierV3F9BxwlxV1ATQglsm+6NrJ75Ego1
	 2/Nh7ODCfJkuRQGu5SgJ0f/KeTP4h//zsmfmu3DqSkz6/gTCFcVuM9QwQeJQV0fi5fUlg
	 14lXEUzNwwkkWYH/mv5HxgYWPFHnG9l/24HDen3XpSoH6BE9HNPK9ut3DnwZ43Q6ETCIe
	 ZZjCVKCz9DqnPtvv9YVtDSQUn4gBVkXRPwRYrE9BZ9sZLNUu+J395Q5/bZjlyL+iKyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798389275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PeZJkkN3K6r4nrpcDPm6/mgWsG+VvSImctsUXvnrouk=;
	b=ILcFT155o7BNEDajBCMH8Rdj8SmudkM22tGMUOVTSo8qWqgYmZsgsalcIWcJ+lgQSJDk
	 WBCkVjSVJKWx9GAoQ+XBYThF3JJWMl5YI3A7fKCo3IQXdofunS83/ghWuPXQxe5l4znBQ
	 REfeTL8ZDzexzjLKKqetiZK6MJmxaane2bIDLDgc8rLNoXRrTKYPo1q/n04+mwcRvRnTQ
	 v8yFYGqJJI3e3F+2ANE+uBdkIv+a8ZDAiUfVZ3aOEASZjPbT5BUo/eGBJZSis5hnFH1IZ
	 WEB01F3vzATuUq4SfP5zkpDLcUMoekQjXYgnjSfXkwlIXTfTUM6mMkOAh9dy3NPYzng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798389274;
	bh=PeZJkkN3K6r4nrpcDPm6/mgWsG+VvSImctsUXvnrouk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=GB5TnIbg2LJq1shDfIjsSTR/APaQ27kxOchbDmDL9JGd+3+gPQYI5P3cJvRPTWylZ
	 DkeqQx3ZQO3cj0KGW5elwI+7k0OP2AenqCfG93cxtDUEPTGpocf4+D91oomkt1GX02
	 pwCjBFnvyM+UqqA6skYpewGJPBRlz94NQ3QoXvb3GG0OJ3iaZkAKdrOiVeWX/xIyln
	 lSrYEgTjZekDncsTbXxT3Q2hp2sH0WIbLjn6pXQvJqaXA6BWVcZTFiiQp3ALf8sm2+
	 953wlRq9ZSkrbUgAv4knEl8arJnYZQYR9qXvsoY6PIb8WQVTtFPg3if18MJqWFFBnv
	 X1H8XrYxvhnFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DDB79808AC;
	Sun, 27 Dec 2026 16:34:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 03803D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DD44640508
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k9CHFD957Pmr for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 16:34:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5730940500
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HhQRSPqn
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5730940500
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:34:30 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so1195107f8f.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 08:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798389269; x=1798994069; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GfQoM0F+d+jbwYI3Vr5MdmWw70s6kZY8o7EW3jCUnhI=;
 b=HhQRSPqnRFhYbawApvSAUwo1vNaKm3s8woRyN75dkgVErBPW7womHfLsThY0G4mmAZ
 j82gqsaYXtJ57WPYaB3uLVNGjRwqLmGcrMG+BCvdkOIg1IkO/i+lI3V4FgjgbQH7yuDN
 K9DCEMFLqSKVtHMbWoN5vLaJZpEdd0TB7URlWnttsblFf48ATC23aGfiAyD4rzwg/n1U
 S1s7grYh2csjkmZoYsjOg48nNXzyHLUZhrFU+qunK0OFFMpqnLy5zOGD4/IsQZjOa2rt
 OQOou0ZZem78XgrZrG3YalgjCTOyLuBIG0S3Vq/eVIhGLM0oghkqliVKv6VHphCExDWO
 /rKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798389269; x=1798994069;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GfQoM0F+d+jbwYI3Vr5MdmWw70s6kZY8o7EW3jCUnhI=;
 b=o1TvwknQdoe1d+n5nqI+F3ee7OyMRTMEFeBW9eKjJ19hnKn33wcdyWp8jXFHk/+YeV
 RFnO3IyA4S0NHN15R7T+4mOYo08SabjjPJzbSaL978EHVLVFPcSsHSASfB35EuUDOZjd
 NMFsTsU3WsDJcfTfkDrgT7iyKbQxAmicwTgnYY2Iffq13xyqpw8ILiTO/Oauj/fRjQva
 NcsNFYk/V2g9hqua9YwQPhQQLuYOptessyjTxO4HeASpTA7wUewXMjquGmV+yGBO6UE8
 nZq9o5WUKqvHatXI9V4utJfKJMib3que0g8YqEnP9fMlYT7uGjcltMUwTuYQC1sxtiVF
 fmPw==
X-Gm-Message-State: AB4q+uHSXTm2k/w6CPbYQ40V1M9pITmrVohC2bhWWtnllbi82kaJIyf0
 iylbY/zqCQPl1u3ct4zYlNjPt7wH+b8+TMNlqu8qw8phS7rzGPqU0hbqZUXbNN7o
X-Gm-Gg: AZFdTZc07zUMK60x0FDsl3g7CF/KRLEXA2yxMWyaqZ5oQEbOR2pUldZoPX3t/fAkKX1
 /q3Bl7yPuIJFpgciAhO412DGYoNL8KnD/qkztge+yp9y1Rzgu7fHajQJPZkKXnREkiMqORzzpwJ
 c064UsaPJLk7M+A8yzs1P8XDWpnDamq8YZzMRIsjkSZETniZ8YqgXe8NEkb0CXkY7Bl+3ddvvtA
 GNknL60pR8OWbjzAoUTj4VW6mbCVbbqSHD3cqCcSfLoRQoWzhw6QVednwmCBvVSuYp/rRuLJ5Zm
 I6CP+tHoEW9g8YIPNkKI85HIsIAv0J9GzP4nJDU/pg7zNM0YryO7c4/Img8g7RRA4dTmrZ8G7JF
 6hM1hD/HiSwxk/GPV4eK+8OK5Rlxw0CBu14SnYUkY7pH9O3jO3lgzvgdhDQj+gwEnnZfLeBiXDI
 AzRs+5XlLksASFF3hmzbGfC0rQMxevxO38ch+lHFJlZyKHJPCx3Gp+1g8QJ6cZ6i09At/NtsNzI
 1MedTrbx5dfPY8aeHP4yAiE+WuV68TEDbqMZE9/EvmF3Fxm2MCkj5PKyIuCc04TjyYAqLFD9iEP
 RYQnapfcyZT6tGyzh3cxOfkBKT2NwughD8vO9Wa9uqngw8VsbqLSmnWNMSpXc51qbWAlObe2
X-Received: by 2002:a5d:618c:0:b0:4ef:e29:397d with SMTP id
 ffacd0b85a97d-4f00dbfde5amr25248933f8f.27.1798389269150; 
 Sun, 27 Dec 2026 08:34:29 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm34500626f8f.15.2026.12.27.08.34.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 08:34:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 17:34:13 +0100
Message-ID: <20261227163413.345825-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227163413.345825-1-angelo.compagnucci@gmail.com>
References: <20261227163413.345825-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 7/7] docs/manual: document board readmes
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

The manual shows the board readmes. Say in "Adding support for a
particular board" that a new board comes with a readme.md, and what
goes in it. A readme also holds what goes beyond the minimal defconfig,
such as the packages needed for a graphics stack, so the defconfigs can
stay minimal.

The chapter on the asciidoc-document infrastructure said the manual is
written in AsciiDoc, which is no longer true. Say that the
infrastructure is kept for br2-external trees.

Both chapters name utils/docs-to-markdown, to convert a plain text
readme or an AsciiDoc document.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- say that the boards are in the split HTML manual

Depends on:
- patch 1/7, the script it names
- patches 4/7 to 6/7, the Markdown manual with the board pages

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226174753.581875-8-angelo.compagnucci@gmail.com/

 docs/manual/adding-board-support.md     | 15 +++++++++++++++
 docs/manual/adding-packages-asciidoc.md | 23 +++++++++++++----------
 2 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/docs/manual/adding-board-support.md b/docs/manual/adding-board-support.md
index 8f39450a7d..a48dee6b4e 100644
--- a/docs/manual/adding-board-support.md
+++ b/docs/manual/adding-board-support.md
@@ -44,6 +44,21 @@ create a directory `board/<manufacturer>` and a subdirectory
 and configurations in these directories, and reference them from the main
 Buildroot configuration. Refer to {ref}`customize` for more details.
 
+Also add a `readme.md` file in the board directory. It is written in
+Markdown and tells how to build, install and boot the system on the
+board. The split HTML manual shows every board readme in its "Boards"
+section, with the defconfigs that use it.
+
+The readme is also the place for what goes beyond the minimal
+defconfig, for example the packages needed to get a graphics stack
+working. This keeps the defconfigs minimal.
+
+A board readme written in plain text can be converted to Markdown with:
+
+```
+ $ utils/docs-to-markdown readme board/<manufacturer>/<boardname>/readme.txt
+```
+
 Before submitting patches for new boards it is recommended to test it by
 building it using latest gitlab-CI docker container. To do this use
 `utils/docker-run` script and inside it issue these commands:
diff --git a/docs/manual/adding-packages-asciidoc.md b/docs/manual/adding-packages-asciidoc.md
index 4f218bdd2a..fcde4040d7 100644
--- a/docs/manual/adding-packages-asciidoc.md
+++ b/docs/manual/adding-packages-asciidoc.md
@@ -2,9 +2,11 @@
 
 # Infrastructure for asciidoc documents
 
-The Buildroot manual, which you are currently reading, is entirely written
-using the [AsciiDoc](http://asciidoc.org/) mark-up syntax. The manual is then
-rendered to many formats:
+The Buildroot manual is written in Markdown and built with Sphinx. For
+the documents of a br2-external tree, Buildroot also has an
+infrastructure to render documents written with the
+[AsciiDoc](http://asciidoc.org/) mark-up syntax, as for packages. The
+documents can be rendered to many formats:
 
 - html
 
@@ -16,14 +18,15 @@ rendered to many formats:
 
 - text
 
-Although Buildroot only contains one document written in AsciiDoc, there
-is, as for packages, an infrastructure for rendering documents using the
-AsciiDoc syntax.
+This infrastructure is available from a
+[br2-external tree](#outside-br-custom).
 
-Also as for packages, the AsciiDoc infrastructure is available from a
-[br2-external tree](#outside-br-custom). This allows documentation for
-a br2-external tree to match the Buildroot documentation, as it will be
-rendered to the same formats and use the same layout and theme.
+An AsciiDoc document can be converted to the Markdown used by the
+Buildroot manual with:
+
+```
+ $ utils/docs-to-markdown asciidoc my-document.adoc
+```
 
 ## `asciidoc-document` tutorial
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
