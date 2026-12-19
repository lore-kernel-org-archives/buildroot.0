Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1845E606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Fb7YWYRH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Q2LBM0V9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2484A40D0E;
	Sat, 19 Dec 2026 10:26:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id an_Anyn_u-iJ; Sat, 19 Dec 2026 10:26:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BA4040CC9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675980;
	b=csCMhgobVr70v3EKteXt64mvVNo/Bi0CLvhRlXpBapqhwPznfVq3vJHAgfE4OdIa+fZQ
	 LfHI38WCyYbifMFJElSDQejF0S4eKdrWop0rMazGVTYUyM8THpixvVgThsr0Z1lC5xDyT
	 Sf2AC3CDXrc/seOHp1gOeVI68LLDz2/m9IaVlD0c2cblhCEWtY1C5UGJObi0WU2cquNXs
	 5IwWH6W9FD2EGmKRMxL3vI1jKsyzCR763JfO+Bi/mLwTRKfN54/1WvCsaxSf6v8lisVun
	 1zvarcJ/t9fgXNBm8tGL6oihzn+iC9vk5X1TluixmyfZuDjfafqY9+8OlduBoNKeigA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XOzmiSJVWlUgq8aM6KVsiPeHuOzfiEvbwVxdUOqTVTI=;
	b=HSr3GjSdeTrZ9w6gQCtSlfkZd1+JeCrbAmdEfsUrm/EtC5aBft1yByUBTQQhtb/UByS3
	 U05uiXwbsOLqGTjZSiYhB8fCIXqo4HkqRv/5TqfbAk0sLonUQw0wwgiQ//YPk720NxZ+C
	 +3J3ahXnxVt1k3uttM3l9xTIUjjF+MKgygXA4tI6HHQtslneblu1NgQ0LiYa/9FybuJJ1
	 L3ZiiRRjxJKO/WZk/cIsQa6modpx3C/tWnD8umKwznwpRfSu1qwCTf/qekSB8IUnAaANc
	 RTQ6EwkAtl/cm77MGaNQaDD+V6gBw0bTpIRufZo+mBephyEiqcu+gDVPc5ectXhlw5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675980;
	bh=XOzmiSJVWlUgq8aM6KVsiPeHuOzfiEvbwVxdUOqTVTI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fb7YWYRHbvjcGqsXrDSvaI83NvRjW0Nnd0x0W4zgyFyDgbCMo4NSKP8gQss8Vqbwn
	 QAiRoYgyK2C2x8DF5k0LD/tjq3/zOgfW8IvG43KgSwkPotM4LU0rVW5GKvoNMYrVrC
	 qTUXgW920gd//Z2AsyrdxZ9zUPEmSl/7syG8/Jp6BqpP4hk+/pcplMnu8E4xcCVIeH
	 fZmJgHo/xAw+tAyiZhAHdSZG/wIu11L8W0WUz6PO8ab6VAeAPOfN1bm2yrWS5kmfHu
	 DkFapvEvwvLgc6qkTEgD2jbEWayWJUVE1T24g77vBI1orabAm+raDwQK4MspiPw5Ih
	 NS65vtApp/jQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3BA4040CC9;
	Sat, 19 Dec 2026 10:26:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A0BF21A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7FFEA4007C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O98wcOP--IF5 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 69BE640063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Q2LBM0V9
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 69BE640063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:15 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erdkxKqPM6VSherdkxLNaO; Sat, 19 Dec 2026 11:26:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675972; bh=lrzTsQ28/lLy6Ej+Dsvt//VZn4gcWmouIZJnd2DBnhs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Q2LBM0V9/mTmy41m8uQgW+Uxo2bYtZeih65Bftr2K+tAigh/CWDEpBdtva7IKdLsN
 6NFIdgIuN1N9219cOvEe14MdFGrWwtYJ7WQRgEVO3scc3PXM3YTKAFdryoTDwsP8GN
 JouTr+iy0O3F6upS3eF4/QdGhdoW6FrJurLaFJMm8S+FEqTZgVxCDnrxtnLDSHhwgD
 6fKzZToRGb9S+1LUNqEjp3PjbcKt3esoHBVEGT5x76vAVfxwvVW9r7ewqBaNHTOjpx
 6LvhDDoYintjsaTkp2KKYgGAB5cpIrEWzMv3yfnJgmccCAP7JLHvT8ufcoQLE+VDTP
 QP4XKUhqWbXfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 19 Dec 2026 11:26:12 +0100
Message-ID: <20261219102612.365203-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260303182128.1242999-1-chakrabortyshubham66@gmail.com>
References: <20260303182128.1242999-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCSirLOHyzRfYOvXHS3JmzOIDNGxEL+ZtogJ58cOzKUafxZ+5qkB2AeaA0c4QJQz05oK27wUv8iHW2X/hLaT4YOO/2yXwvG/wF/Zh4ynLHAwIMIZjvQf
 /u6b1Jfj20apBrVwNAzY7eHaN0x2PnLnJfUYkkDestZhiuHdC+FkLcDkWu/iPs2AGK7X+EnAehFcDHB/tTQK5hxV61UBqYcCgjLn7sv/Y4br0aW4CaJnhEWl
 lUOpxoBvylO4dM6GA2QBxrDm88JYojvmLAlk4YM6L3TFQZbtQpFZzSeQpaWcqzzpEt6tGaQ6Cq8xofEav+9S2Q==
Subject: Re: [Buildroot] [PATCH v2] package/icu: fix static linking with
 icu-uc for musl static toolchains
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 03/03/2026, Shubham Chakraborty wrote:
> During static linking with a C application and libicuuc.a,
> -lstdc++ is required. The previous patch (0003) only addressed the
> shared library case (Libs.private). This patch adds -lstdc++
> to the main Libs line for the static case [...]

this one is not needed anymore: your later commit 66754d7f50
("icu: fix static linking by adding -lstdc++ to pkg-config") refreshed
0003-fix-static-linking-with-icu-uc.patch, which now already adds
-lstdc++ to the "Libs:" line of the !ENABLE_SHARED case.

Applied on top of current master (7f6f6680ee) the new 0004 patch
conflicts with 0003 and breaks the build of icu for everybody:

  Applying 0004-fix-static-linking-with-icu-uc-static-musl.patch using patch:
  patching file source/Makefile.in
  Reversed (or previously applied) patch detected!  Skipping patch.
  1 out of 1 hunk ignored -- saving rejects to file source/Makefile.in.rej
  make: *** [package/pkg-generic.mk:239: .../build/icu-78.2/.stamp_patched] Error 1

(bootlin-x86-64-musl + BR2_STATIC_LIBS=y, "make icu-patch" in utils/docker-run)

Two side notes in case something similar is needed again: the commit
log has two Signed-off-by lines and an "Upstream:" tag, which belongs
to the package patch only, and the package patch header was hand
written ("diff -git", made-up hunk line counts) instead of being
generated with git format-patch.

Can you please mark this patch as Superseded/Not Applicable in
patchwork?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
