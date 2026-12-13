Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9131606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B34wYX14
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A875140711;
	Sun, 13 Dec 2026 21:25:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HnpCSCRPtYp6; Sun, 13 Dec 2026 21:25:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA6CC406D4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197130;
	b=kO1JTTQVgrv/GwzN6kKeC18tMhEI7AKty9rygaLgneTtwxftWcZKFH4o/73R1aeq3RFq
	 kP2B1HIkqZMb4dNwynCwWasmH3+d6QbXkq0nNgd4KpZv4ChCWpHohD+hzLthU4E1GnS8e
	 F9G1j+BomapnIMgEGJFusNjmBoYyoQQN8zrDdj06sMmnVRnLbHLHdLbmSWAH9PA8fg/4c
	 n0431cCX1a8QQEAgovMN0gyA92e3zT/EZKKYBD9GBvJIOCBK1xL/CRYKIritr4TivjaDu
	 QpWGW1fROEvH51QpTdKKfS1izQX0eJ4Ffhy7C8zE2UnWN1hBeCAAcGEHeuoJG4UkuHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=r6tD0NlQ/saovdg+bVHlI6GVx0G69BD1TA5jNb8jnRk+HkeEtCMt+WF1mFp6tTg3qykI
	 OPzjDRPSlFplJHi1LO4VuVpfOavvSvyAnn7EOR+rcw0Fzg1BjP8OxHpViO+RhxjJbFdXc
	 e0RJQhbOJtzq+gaRRPeMnXbhtKIP3m1MDoSnNnjHxmL2BPRZQqJ+nzXDfEebjEG1HBRre
	 rNY3h7S9JMaoBm396iOxIK6XTxBlwzoPGR4P+FPPUZTuMqVuctZQDqvLbeKzK93uR9YSv
	 mUgyrnaNDwS5oBYvdoa1ZZRyKe56mu98h9Wlp+EuCk/J8dVHCjm1qoiUnP/0BeTpArg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197130;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=B34wYX14Ep5R7hjvuMFMURfZY5DTAlWw9BK4ach/1WBHscSleM7RaQ4/mQfA+tPPp
	 Oq1UkQ0etSGGVdVWq3jJTqxiTQSY1nMlysINk0Q0q4Hb0C0rjD6vyyqXXI3IUXvt8k
	 es35EB2Q2AoE7eyWzElAoFOAlKCdqlWnpDxIpDTzqpFvETQ8fMxuY1TmfnxRNao3HQ
	 DXr/aeMHz6lD771iwpJ3Ahkb+VCxXTcBoIjzOlqiq2mrm3q9hEVyQ+Cmmm+mTekP/b
	 8umLx09zksOovVkISsXhGjLfXPh0SJ+/ctjb+MXgoRq/NRRIl2XcDJMm5Av3Hg1jMQ
	 BX57gMpFeCOEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA6CC406D4;
	Sun, 13 Dec 2026 21:25:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FECF372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:25:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 61CB2406D4
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:25:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9KrybbszOCN0 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:25:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C04AA405C6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C04AA405C6
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:25:28 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 1B80713F88F;
 Sun, 13 Dec 2026 22:25:24 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:25:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:25:24 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Fiona Klute <fiona.klute@gmx.de>
In-Reply-To: <20261210223840.3536640-22-james.hilliard1@gmail.com>
References: <20261210223840.3536640-22-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4f5b55848daee38de083fb9725399aae@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-platformdirs: bump to
 version 4.14.10
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
