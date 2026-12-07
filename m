Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996B1606A32D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 18:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jtB9PlEP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74115408E6;
	Mon,  7 Dec 2026 18:16:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6oKGKDBOGZfT; Mon,  7 Dec 2026 18:16:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2AB9540740
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667371;
	b=TEAZvWPnAYUdJ8vY6rjbJHji6pHowSb0tSsYKdirYEjTlX1Si8xxQiFCzUIq4sIuVfu8
	 T/MKvlBkAaKpw9BxOjQ8fd28GZtIOWj3+ARRdYQGGg43jWDjxEevATskLQV/WxflGSop2
	 Ao+uLGvd5XGhaDfHfaT/LyZcHGvpbu9W2Fr2TPvwQEHJiCXf1kV5SetnjnxEpWUJ4TxFG
	 mptgjOAapjEWBbuJO/D1EF68Ibu66+RKaWq5oI0BWGn7NAWHLx9uRqRQCaMN9cLMUSyPH
	 b/4U2lWPz0BxQ4Vb4+uoX9ebwRhlzC9Tys9zmUWmrMIKquogD6aJzT4tbhCW7Me1Lbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=O+mNfgYqCHg4kXc2BPq9WrQH1Avm4iz2RwORkRHOr6M=;
	b=M+nwqcuTeQcIze8ovgPKeD4YOioFDHstOzbVy1N1tVuTxIqH7wrQ0n1+tEvFLdA4e49a
	 5l4NrCFTzzJI/7iIHzJcHKqjDCVCT37xu3xnLWOuYS4X1sX9SQK4CwBoOZ09HiOu+JbKm
	 oVQf5zN1R4ElmdRaj/qu1tI58Z68AKEXH2UGgxxJwdRLExAOInI+zPyruIvgT9gUU1a/H
	 oFiyDEkkRURrBvuz2YU32K7UbAPSFdvbN0peIztcqAaZkZGTAunjBHhPY0t6Ve888bL66
	 c4BWdiwEpgszIjPsTSSi22EGmPgqaf04hO6qEEBs8pmryfXHPD4rpfTCtMNiFFWnm+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796667371;
	bh=O+mNfgYqCHg4kXc2BPq9WrQH1Avm4iz2RwORkRHOr6M=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jtB9PlEPRaGccMS8R41f6IORRLts0gODhini0TU334AJTLEZ2sXLfIIVCzTX0Q2CI
	 KxwTQ19/DYhmGHttTWYg8ePUyV4lfd/xNpQJC12vbNNnuSN6infX/T4DyHsUoWWsvl
	 CC1BBftQ985K+exB4kpqqp/kKt744HYkBthKYjfvtWURyiNK+4V74e9JWhEHOSAWPz
	 8Rqw7M06M7bk9UYoX0/pe107TxTnF/8Ax24wJ/XJVcCXtb9tQ1lWsEx9mSSXDTHzeA
	 zSRRWwTvDxsv31D/POst79jEC5XoJTrVAQqZlR7TBQOubbZmF7loUT8BPfe3U2C+De
	 hFZ0yuCFzgNyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AB9540740;
	Mon,  7 Dec 2026 18:16:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E2F4B158
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:16:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D4C6E60624
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:16:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QdoQ9TRaPSZA for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 18:16:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 97277605F1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 97277605F1
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:16:08 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id C4173780502;
 Mon,  7 Dec 2026 19:16:04 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 07 Dec 2026 19:16:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 19:16:04 +0100
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261206211119.394776-1-ps.report@gmx.net>
References: <20261206211119.394776-1-ps.report@gmx.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <82af7efc929c01f49808f4d9c849870a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v1] package/linux-pam: security bump version
 to 1.7.4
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 22:11, Peter Seiderer via buildroot wrote:
> - bump version to 1.7.4 (for details see [1], [2])
> - fixes CVE-2026-137898 ([3])
> 
> [1] https://github.com/linux-pam/linux-pam/releases/tag/v1.7.3
> [2] https://github.com/linux-pam/linux-pam/releases/tag/v1.7.4
> [3] https://github.com/advisories/GHSA-mfg6-j8xv-3fvx
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
