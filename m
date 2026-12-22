Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22680606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EZFj4eXn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mGR/ZzSP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 028DB60B0E;
	Tue, 22 Dec 2026 22:54:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-x82L0orazK; Tue, 22 Dec 2026 22:54:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EEA7660A92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980050;
	b=ITzQXjOvpz9C6Qp+r1dt+hSN9WOguJ3JD4KbVTPf82RIbGqx7aQVmtnrX2tyj/zIMbsM
	 Jj2txWDwXdVco41RRHDPD5Bid9uh0bj+k167SIdAIYmhxVsh7agdPBz4zjLeLzFT2HJie
	 gds0xa9lRJtpTckZ4HrnIdggvONEV9I/YqHoT8hNF7DZ2bsCZGIHHH2FBKTX22W0sJazq
	 y8RhbKrH2MHQTdsUt5U8qWut/gtod6qgtD+ygFrj4UjeJwv7dgopedqI6ypD5Hth678LB
	 CQMs8H+zvrMy7f8ACKt5SB1eLNePb6EK+PHF9UvUzVSC960yk/uA8LaZOYrx3TM3/Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=JUvY6IlAOfS5JKqsJaWnwZCiP+TI9S99IVuB+ob5JCg=;
	b=eqjhnpQLszMtHts14ACoujGN4TrcwlWDsd5xa25fUl6wdxnAH4uuYzHzfu1V62acyXvM
	 9jkG/86NYE7+EgOECEbU+7+xx/8nPUdYSJiO7SYzYFWPQtln6BVFskYy+nUdAfovaOeko
	 N81wdRrVjmktAlPNeE60i0rnvfPwLoTwKgx1JihyinLv529jTTVBXeKjcV/le79eGIWlR
	 3ugptu4O6eTPuFMxP4WdpGknIonb9QCtfcyds1QdAGGJzQ4PbrVlbX4yMSF64pT3FYG7T
	 nnC/nc9wd1d8MCo7waBq8XBjRUyHZMKQ+vZEi+OenmJ+kJ5cVyifZW5lgXbqeV//M5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980050;
	bh=JUvY6IlAOfS5JKqsJaWnwZCiP+TI9S99IVuB+ob5JCg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EZFj4eXn+GBWiz1NV+oUkt2kqxWN5LE3wajMQa3+svRPlf3tpjUNdUHqdHDRrZVyd
	 U0L6++C9+Bf7ymEu+Iem63254q2xUNFVxfLNidpAr+/37IRiaFgha1faU6nARO2jb1
	 4xsUcNJvRVq/CY4Q1O7EERA2TbiU6VP1v5mwWqln5zSKT7ZzyKOW+kdOTdU2K4LFxg
	 kY3AcgiO1fJyfCxq5obb0unZRIKaww3w0xDTCyegSy9NceTynQM8IHXoUi7ZjXb1gV
	 iMtenZ4qRmMIbpVhtTBfAzCH6k1V93r+RscKl+Tf9UqQFxkGrx1nREQBHzQO9MzpHp
	 gMskhIBC4MmVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EEA7660A92;
	Tue, 22 Dec 2026 22:54:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D3D4352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0155780E86
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WcmJMdC_BZIm for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:54:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 82B1080E5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mGR/ZzSP
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 82B1080E5F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:07 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8kAxSD23W4Wdg8kBxf54X; Tue, 22 Dec 2026 23:54:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980047; bh=wVSqZEopEOn8gFjtBqlWKTH03fKNR6SIQ+TW+nUqi5E=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mGR/ZzSPlSX6WIKQogZpWQacjQE9OpuuDTA2IqySO3NE+Hwedt4Q2VQbaVuz/bolW
 BbERKHZrdvvq7uniWx0dObeM9TM+82zHGqUVrtT8qcLDHMwl6R87MhemPZSAJ2WIEv
 w8Y+SKx3V5g65QzksVII8ZjpfRC4seqMEBeAvfX5dzm5kO67FvLvrpkD31XgqUD2RL
 uidUWkp+mLFodE9hufGU+mYn1QrLJ8Lm4PJEEVG4AGJFbti1i6h+dONKyj2pqHDTC7
 fd5iHN4z05yCRv3MyFeJvzK2kt1W5pW0zphT57GDfVmRtntZE4g9qB/YjJnww4KI70
 JxN8K024/b9CA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: William Sherrer <william.sherrer1@gmail.com>
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 23:54:06 +0100
Message-ID: <20261222225406.1491388-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260312173714.1428063-2-william.sherrer1@gmail.com>
References: <20260312173714.1428063-2-william.sherrer1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMPTNWeg9oXtIaYFfkdiiAJKU4B+qD83jfdrQKhNEJcKaeKVRCEJeDkg364BnL6bzj0g9LJmevVpK4AlfwJw0zWBInADqo4KsqJ2WAsBZkZfaxdY/s6N
 Emks28kF4k/t6hcD9MXpChLanEgLLSaw6h1u+PdpFdG6tchRkR01sXuzlaZTt4xN9GGxWmfJsw/McdFuZ80lcq0wtj0fZvkkAGW4oWnOouMtxM6iWshMipFk
 2nAAOVkVDKmY3tGMyaqHZ7sLFAJiOQ6BC1v0ZgOuU6k=
Subject: Re: [Buildroot] [PATCH 2/2] docs/manual/adding-packages-cargo.adoc:
 add instructions for offline vendoring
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

On 12/03/2026, William Sherrer wrote:
> +add a +config.toml+ pointing cargo to the offline registry.
> +This file should exist in the +output/build/.cargo/+ directory.

as written in my reply to 1/2, cargo-post-process runs cargo vendor in
the temporary download directory with CARGO_HOME=$(BR2_DL_DIR)/br-cargo-home,
so I don't think a file in output/build/.cargo/ is used. Please
document the location that really works, and describe how you tested
it.

> +----
> +01: [source.my-mirror]
> +02: registry = "http://panamax.internal/crates.io-index"

the "01:", "02:" prefixes end up in what the user copies. In the
manual they are used for .mk examples that are then explained line
by line, here they are not needed.

> +This config will need to be installed as part of the build process.

how, by whom? This sentence is unclear to me.

> -hash check. In addition,  this mechanism allows the build to be
> -performed completely offline since cargo will not do any downloads
> -during the build. This mechanism is called vendoring the dependencies.
> +hash check. This mechanism is called vendoring the dependencies.

why remove this? It is still true: once the vendored tarball is in
DL_DIR (or on a mirror), the build doesn't need network access at all.

Also, there is trailing whitespace after "Buildroot builds", and the
commit log lines are longer than 75 chars.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
