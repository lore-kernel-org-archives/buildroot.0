Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F145606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 18:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=puQm838j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoVajWvT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F22440682;
	Sun, 13 Dec 2026 18:17:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KvTmAJcS3Fzj; Sun, 13 Dec 2026 18:17:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 228754066A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797185878;
	b=OJcMtb3toaUUP6PSu27fSbh3sKFJ99GhLJVFIilsn4epej/cOpUiFqx/rIu/aoq3+W8+
	 xO4r5f0UgHWfnMyKttk8SYmrNg5iJ/u9i1QnjSefKOIssN8gOm1ASIZiVfMren5uyccbn
	 OqWTKlbEMpAxyG/CKjQCMGgc8L4UBXNsm8c11VN7V55EXRlrTqL5mX6SmZzGJwTDf6C2J
	 HVwg4DNViQpHk3htPODYUvvhrb1uv78e2G1lV0A6X/p9u2KIGfnQDWkbJMbGlMHBmuPFB
	 kTPWCiviTjk6cDN0ZIuflThIR8Hs1pOBODvz2ySMPz1EcQqjiMHu5xZbfVx9sZh+ceQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797185878;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=o/g2zZ/82xhUypoVvJdZ0jZPlmQP0SlQG3/fSE1XKS4=;
	b=KiRgCwrTNyNub+BVCXyABAvgHBTfM045Et59DmbMe3tmyCiIfRxf0glpSNSkygrfaK1y
	 uIU0UX8WXRO5Ore4HXIwUBya9/wTaGfxqmG+J0+zgIGXidO7vGXQl/q2Ymf9332HtyK2v
	 4DKRwln8GHL9G+Nt8elleLhNdjK1CzHMxanAN85ZIS30eIw/tLiRsUg78WrhgsG78Y+Xz
	 Bg52nyeClL827M8klfELe5d3W3mIKhNydasyjRvCuu1eE6wwrFiL1dP7Fb9Trboyc/5u0
	 AxduxKYjAR0eo/HLI3yO6GpcKv6c1i1xQW9IJd3AuWMhsPJSKBtV4DTtTOFdhA42QGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797185878;
	bh=o/g2zZ/82xhUypoVvJdZ0jZPlmQP0SlQG3/fSE1XKS4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=puQm838jpmOwbC3MUC28UfgFiZXpwDhPhQDWLREmcuDn68Q+0kQ2I9AsTFJ8wETpR
	 YhpkETkNj1QSHVarUHRpYZkMbLtVAoKajn4szQ4/BjkeG0INispEqnANRSshjkyJHl
	 gxQcMrjtl4VBxoa46obvYUI6dYuacT8JaN6Bli2kdjcPwzguR0nt0kVXTvhyLajYZ9
	 8HvycTC3WDs2bXrMYC3BQ5uJ3NnCxZ4KmAhLxjgW69EuBwnhaB3BHjDQlTZS0S1Y6N
	 o1roUSu3g8wqixoESZer0vZOgnlNggfTfd/tF/CionfWD53lAQpweNlwOx3GUtOwIE
	 cNBMtVJXvoRpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 228754066A;
	Sun, 13 Dec 2026 18:17:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 56DBCD3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:17:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5436780D74
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ibTpMi7lsbGH for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 18:17:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C2B180D6E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XoVajWvT
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2C2B180D6E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:17:55 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so23107765e9.3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797185874; x=1797790674; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rBdMmRC8l2TID0EHjbLcuz+CnpjXU2R1AWVI/bnsj6Y=;
 b=XoVajWvTI0Y9PW7eMPSMz+c6QEhWgdBakDONAqN/rTE6il9pr34xnTkS+FjheHpyWw
 MtXvO1tWsEUQcDcosJrLzRLq5cHObSA//N37RaDcpZEq0b/x/HgvWfKxxekD7P5yDtox
 2Bw6MT9BpaqKA66PVrUroAFurMfbnINi4r20b14T6DEFXIBnva7xSoN5W5h2q80sqZ8C
 4BQhDe6zLJYkUCl59N2koPJIxq4l0UJ2wodJQ33X7cc97wGhZ7C5o8/sRp3HHo1ku7na
 AlDeXX3Rh/vcGCBy/jBRyLfgpWFIKdzpqi1NHyRYTTh97bWLpvrhEUT1AblyVDGvSRTq
 4l5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797185874; x=1797790674;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rBdMmRC8l2TID0EHjbLcuz+CnpjXU2R1AWVI/bnsj6Y=;
 b=Mprn1MBoqP74Rp0LnzyZ1Xv3VyRzJOshcLWtS3NWS0JxjSyLkKWlV/hV+Z8HEeuomd
 +teDlS1Hes0ncGwH4DpYR44n4+b8PG+pULBryxlU0AYKRrAnBS8K69Q/7/JmoIQalXL4
 14xgVG/aG4ShD4J6H+iQ/0RocejCCbiZ8sgw9t8eH1Bq4mZOKSObC4QnjWbTkXBjF49Q
 fTDfSikYLskNTmlWIUQXrOpag0toWqiEyUFCiXac4JjdgxDrJWOkX/PaUtlmu0DkG9mR
 t2qEKNyVYE/t0VlEg+b3nY2pkBch2XkkdxvxREEQul9sYfV5vDE4f3pz6h5a2GoLcfqk
 hqYg==
X-Gm-Message-State: APuU4Z8hvgIZnB2u2V+29gjueufaJoZ6hvH43qjuj+zoPuKiAFs344Ll
 yTWKGw/FUbRbGJ0QlR6gBcIOHMuu2U3axxe1ACB8GGvtphoV5K50EVdZojbvhCHh
X-Gm-Gg: AZFdTZcjZe7JcXlsO2LQVAbIqf52SU/AvMQu5TGuTYd9feEsvbU0vZGP5I1DGgiCqUA
 pCDAmngq83VIEcFSwc32cogqLFGSCWoAmp7yVWcZIVxbskjxN8QfY/tz1psYDmiKGmHl0LXmlqq
 JW2u+SZkPgY0KgwpRy2Ujzem+1Tg2nOeRouJaM7KmssXm6abqboBLXcWO7Oms01NKm0441IMDpe
 Eo79sO5Q2aICBotXUislLtEIt20U/qj9y/P2S8PsIKwTOguE4S7xL2t/z+eLidqBOVK0GM6uhR2
 I5Mx9K9vVDVr/S1LRqbHgIcN2TUfWtup7vup/ixpQBmgeq4NuoQiBoa3M7mP2MdeC9XPoHhh4jC
 Gea4onFPzAJA3k8OSZF1JoiHdUsO5hrufNg7fiLClsVmz9S8PQXOTUvDvMwuYYJsKIn8XrXc4yW
 O6pNHqJTpkdteSfPCuzOo7K+5K+QBDwQOdOnt+qPb6b+aNxTQA3HCDmb8WwnDMBc1yZt7EgtOX6
 jiv6shF88qZShW1Bq4EF9Fsdty574JM10UmSEx1QmuZVwUjZ6Jf5mfcyiuq9s/0OufHgkfUBgl6
 lmHD0aZuVuhr7hzPpFkMUHJ1NsQ9iRD2Aq2OObRiB2GAb6xsA18r
X-Received: by 2002:a05:600c:8b76:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bc34d4f2a8mr86083145e9.13.1797185873645; 
 Sun, 13 Dec 2026 10:17:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc393c6576sm52510165e9.0.2026.12.13.10.17.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 10:17:53 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sun, 13 Dec 2026 19:17:51 +0100
Message-ID: <20261213181751.3366596-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [RFC] Converting the docs to Markdown,
 Sphinx and Read the Docs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I worked on the "board documentation" idea from the ELCE 2024
Developer Days [1]:
- make the board readme.txt files easy to find, as web pages;
- move the manual to Markdown, with a sidebar to move around.

With the help of AI, I wrote a Python script, utils/docs-to-markdown,
that converts the documentation:
- board readme.txt files become readme.md;
- the manual .adoc files become MyST Markdown, built with Sphinx and
  the Read the Docs theme.

The script stays in the tree. It can be used later on patches that
still add a readme.txt, and on br2-external trees.

What the result looks like:
- The HTML manual has one page per chapter, a sidebar and a search
  box. It can be hosted on Read the Docs, which only needs a
  .readthedocs.yaml file.
- The make targets stay the same: manual-html, manual-text,
  manual-pdf and manual-epub.
- A Boards section is made from the board readmes: one page per
  board, grouped by vendor, with the list of defconfigs using it.
  A last page lists the defconfigs with no readme. The section is in
  the HTML manual only, not in the PDF or text manual.
- adding-board-support asks for a readme.md in each new board
  directory, for what goes beyond the minimal defconfig.

How I checked it:
- The conversion commits are only script output. Running the command
  given in each commit message on master gives the same file, byte
  for byte.
- Each readme has the same words before and after. Only the markup
  changes.
- start-qemu.sh made by board/qemu/post-image.sh is the same for all
  48 qemu defconfigs.
- Sphinx builds the HTML, PDF, text and ePub manuals with no warnings.

The problem is the size. With one patch per converted file, the
series has 307 patches. The tooling comes first, so it can be reviewed
alone:
- 1 to 4: the tooling: the script, a post-image.sh change so that
  start-qemu.sh works while the qemu readmes are converted, the Sphinx
  build, the board pages;
- 5 to 305: the conversion, one patch per file: the 227 board readmes,
  the 73 manual files, and appendix.adoc removed;
- 306 and 307: the changes made by hand after the conversion. They can
  also be sent later.

In total, 426 files change, about 15000 lines. The manual cannot be
built between patches 3 and 306.

Before sending the series, I would like to know what you think:

1. How do you want to get it? I suggest a):
   a) only the tooling (patches 1 to 4) on the list, for review. The
      conversion commits are made when applying, with the commands
      given in their commit messages. The hand-made patches (306 and
      307) follow on the list later;
   b) the 307 patches on the list;
   c) a few big patches: the qemu readmes, the other readmes, the
      manual. The manual one is about 640 KB, which is likely over
      the list limit;
   d) a branch to pull.

2. Can the board readmes be converted first (patches 1, 2 and 5 to
   231)? They do not need the manual change.

3. For the hosting of the HTML manual, I suggest Read the Docs:
   - it is free for open source projects; it shows a small ad;
   - it rebuilds the manual on each push, with no work on our side;
   - it can keep one manual per release tag, next to the master one;
   - it also offers the PDF and ePub, and a search box.
   The series already has the .readthedocs.yaml it needs. Someone with
   access to the GitLab project only has to import it once on
   readthedocs.org. Is that fine for you?

The branch is here:
https://github.com/angeloc/buildroot/tree/board-docs

[1] https://elinux.org/Buildroot:DeveloperDaysELCE2024
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
