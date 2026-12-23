Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053FB606A33C
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XV7Aju1l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AXrssl5k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1C7760B4A;
	Wed, 23 Dec 2026 14:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aYywfhCMVF1k; Wed, 23 Dec 2026 14:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C033D60B4B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035054;
	b=VhZVUQJf1M4aN2SZYNmxxhmzvxQ3mw/nDWokx4XEkt3FOKnEL4kLf3mcXUZ3f2sk+VMW
	 Pzt8lgU3JGfDH645N88sqgeU8kugFgrLSwJNmBYsDz/WKRVyZ7S3nbLOVk5M/dGQ1xP1W
	 zHsOhl1ntSYSQZCTaME+aGnszJYDxcC/YC3TlRq3rNqwKv9/c8fu0aInKAa1S73V+ssC+
	 +0xe42CcP0tqm6V724LKflrA/pQfWfsSObsLQDvp52qehBail5W5hMlSVAqER8UXkml+G
	 3loUsCIlYmW3w8QHR433OhKgAgjIDvxqSGpXWMoDntP0QKWLrX8Hb7KR8yNg/1SZSXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZVlXxE55p/ZEyaLbLKKyt5j0D7nGZkeNkp4pCEpsjXo=;
	b=e578c3b/hRLxZyXgXj7nsdQjnOsFdiFjOg5y/Rm05cB+Q7hkZ4QZEKWix9xrGla735P2
	 LPE1K+DisqsfFOGkmFX1cjr/Spd0A8Vx4t4YQQ0ShV2Z/PT0YY57/nm2e0cQePxKkjulm
	 Ygk/mQo3WhYQXYRyuvQ4DxvmrJdtwhYJAZcV9I6tsp9mABWNk2UZXS+jZurdZqboJdz4d
	 DACaLKSUzlkC0S+UCRpcONn9C9Q70GTth99UaCZ2WCZTYEY2b2iwM2Z/u4zBZNHKwefmj
	 P8qu5IzIJvB/p8oQw2Y22lBUKSXXs7SW192hJgpWwfns4K4gbiAvcFRHthZSE+tFZlQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AXrssl5k;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035054;
	bh=ZVlXxE55p/ZEyaLbLKKyt5j0D7nGZkeNkp4pCEpsjXo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XV7Aju1lhuJz3ViYpOOHTB+tYPzxc9649Q45PLh/YPj9qNX+XC6OIn/YvC52EfGVW
	 KY1ZATiREkAMiSHhCyof9xisbN5ZKs9HDpbG/pv3Lh1D0CFbRO9EqOvpEYLyz3Ds4K
	 d/DuL/3feE4ra4D/IkHG3TwaUpmzlPQcuV5e7hfsDkTJFqftXcaUmVOox+t6KS6ydz
	 guIJIbF98di5mcn0Wzd1NzaBfHyQzrqc09v8Gi9gbJG0cdP2LcwgLdFVEBkQTv/bMZ
	 UHZ5hhFA+wsCwv/Ovg9pV2ChRGg8dClfleyCyu5U4S4t2V/qzeDkV27UiJmL8PmqXj
	 A00v4qWFjP8WQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C033D60B4B;
	Wed, 23 Dec 2026 14:10:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 50F07330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3751060B4B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ywodS84EA7xs for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0872D60B29
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AXrssl5k
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0872D60B29
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:49 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3JxWkVlV5J9gN3JxGke2; Wed, 23 Dec 2026 15:10:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035049; bh=MXe4yGzopfs8E39jxRNRQcTRC1jBepModN6v973HhFM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=AXrssl5kGK7S1NrpSDXB+r9IQOvpoa1DZiZKC6suOz325w5t4hC1u9vNPIsDone1A
 H6eamogap5B0UhgjTyVuu5tdUHgL8pT7/5R3l9FqGLxDtbNq1uJV8V6f+OadESBEaE
 uwMkW48Se+qF9UKFlLa/t8/qZB60BdG/pDsR3a6OwX3XoK7rCvd8BoBqMyDDLJ0uck
 gvKr+6sqGrqTemJcVN8rxALgvY0KtXtS6GKySt5UVSJJCMx1xVi44egYBC6kr8t7q2
 rUy8nCaUdI4+BKXNJkYVoP1FbKXswsD648YlASwWIvrdNOIXYC3/jRtapW2I9hIUhv
 y7u7bH0WQnbdA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Darryl Newberry <darryln@bitheadtech.com>
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 15:10:49 +0100
Message-ID: <20261223141049.3536692-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <TV5v93tJCMkWFuWyn705bhWk7crBvzx_nfamsgBJ5NOB2dAHEFWHakr42UbVthz5n8IwvqFfjVt0m151cIIC3QGtG36zCFsO59sc-a0qw1o=@bitheadtech.com>
References: <AHK_6fFknkWnG3Iz8WZKEwD9_rVgqsUOgjqu-wpOl5DtVm_vQCm5eS4SILy34w4HfScRe8KDAWio4n1XGnID82uMrtIrQeNPK1HPWE68Beo=@bitheadtech.com>
 <TV5v93tJCMkWFuWyn705bhWk7crBvzx_nfamsgBJ5NOB2dAHEFWHakr42UbVthz5n8IwvqFfjVt0m151cIIC3QGtG36zCFsO59sc-a0qw1o=@bitheadtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD5797u2wJ/G7CfhfcauGyhiGUJEx0+5bNTOMu5ZvyJ8CsVv1Fjox+YJ34m+fuF6IzFhCWNK+GlSpwCnvp0sFtWlxPZNCMXby3dUOjXS1DvSxPEaHgG6
 zoCGJODtLm01xo4nMtp6qUSUNoYBfpSiyVyY0PWrsnavyqXGHAKUh4FwitJgp+F7CxkcnRkCDyOYeZEr8XnEalQvEoo0Jgpvo1Kw6YrBYXNJLSn1s6b+qVZJ
 Y4Gv1thOqcfH+zX2jWzT3U1RX2TYLZ7qLsb5z5LSa9I=
Subject: Re: [Buildroot] [PATCH v2] package/am33x-cm3: fix gcc c23 keyword
 error, update TI git repo url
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

Hi Darryl,

> ++ -fno-pie -fno-builtin -std=gnu11 -g -I$(INCLUDES) -O2 -MD

Master already has 874aba9eba ("package/am33x-cm3: fix build with gcc >=
15"), which passes -std=gnu11 via CC. I built the firmware on armv7 with
GCC 16 using that fix alone. Please drop the bundled patch.

> +  https://git.ti.com/git/processor-firmware/ti-amx3-cm3-pm-firmware.git

The URL update is still useful. Could you send just that change with the
original help indentation preserved? git apply fails against Config.in
and forcing the whitespace match resulted in Kconfig reporting an
unknown option "https".

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
