Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017E0606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f1x/h4I6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB9E080B83;
	Thu, 31 Dec 2026 11:38:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gnmu5iiqwrDo; Thu, 31 Dec 2026 11:38:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B5C0880B3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798717084;
	b=rUp1+/8qfk1BrG2sxfJigsEGEfTVGRU4kS4IICABEnsn1u56jRQKzMsF6Kw0HkQV98nQ
	 vJ+CFKuHKfmnHHNACXsPZiRmx3D+MW7BqhPzgshxfVXXQ0wAg561ui96IKUE4hwjcLiSR
	 0jtbb2JEXjYXHj2h6lwoaXS3yg8237zCow00cJYBMgpwMJtID4HxJDJS3TjHgMR9Xxzgg
	 PSjk8pd9QMxUMqnYqLdVKN+njUHixpEOD6kReTpPAd9OZLnWhytk5d56FYF1vOc1F0sEd
	 V4AOGvPqzmwWhsqX889fK75rmDfuh3tv6q03tD3k9BV7Gq5As7FT1KGMdk+MbjKx9/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798717084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=kdwG3DoBY2bstSXmt3jtsnSi+PWmJSDG0k3SFwNvW7g=;
	b=N8XBmaq4kTLhCk/U0HQh505F1ZoTDenG5TxRnrsATlGB/+YncLggYZupXicKXT5dQtBL
	 WISQgwjr4WSZSVEjuF1oFlfqBw2IEEkVNYUe8Ka0sUxF3zgiS80fi0HRqwUdoyNE518WN
	 Sf9MS90eCCUKr3/wYGZhTCYcBMOZjFia72eowmEsFOfPhk9p70UMRxLyp5cIUwZoL8Nxu
	 mQmlWIKnCBU5kPXKbySRtoP0owVTXMnXzzxeKDIFmKnRc9eAw7d5NO64rVctuhf9w/LDg
	 pqboyYvwoJSj4KFFWeJu4EF49Jh8YAHyn+7PPg+OfSG9qFf0EHWMSDl9lAMeBSZnldQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798717084;
	bh=kdwG3DoBY2bstSXmt3jtsnSi+PWmJSDG0k3SFwNvW7g=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=f1x/h4I67IGwP/fY6I3KP3q7cUNNXuo8ksV2FLSSIbe0z0rcX1uhOw/IMNdqmmBq7
	 eDxtklxdV9hh0ok6E8DtjRDMvHj1p0OsRl643iELw8kP3CPUA7hR/GaOrddqspOWnu
	 JNA4UlgCSzOj3bEQonR49PUpuZUCXsfJp+xx7CHvWjNcCOQset8d0IIgfKPOKI7pA1
	 L+8c3qOAJ7GVJLWMxugF54GEGbq97ujpIyjEc3UeNh9rQ5piHhqBh9cD9NQxVVIrW0
	 iciDE87Qb0mXn+JEN7PeP9/Yfie/wPFdLLctFbycAK0Huh2sKoBGcfJagdt/fXgEp+
	 LIgevV6K5xACQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B5C0880B3D;
	Thu, 31 Dec 2026 11:38:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B8D9E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:38:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 70518400DC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:38:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1XpVG4AWBUSd for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:38:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5AE9E40074
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5AE9E40074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:37:58 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id D3DA1B00565;
 Thu, 31 Dec 2026 12:37:55 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 12:37:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:37:55 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231110728.3741057-1-bernd@kuhls.net>
References: <20261231110728.3741057-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <790bd4644c3837dabdcc8810912269a2@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/rsync: security bump to version
 3.5.3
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 12:07, Bernd Kuhls wrote:
> https://download.samba.org/pub/rsync/NEWS#3.5.3
> 
> Fixes CVE-2026-155834 & CVE-2026-155835.
> 
> Removed patch which is included in this release:
> https://github.com/RsyncProject/rsync/commit/fe924da54a25303700accd55fefa5b4278cc97eb
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
