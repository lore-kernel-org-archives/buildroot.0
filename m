Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CDC606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pFq9DKnd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2AF880DE2;
	Sun, 13 Dec 2026 21:24:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HuDsVViVKfNd; Sun, 13 Dec 2026 21:24:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A5DC80DD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197056;
	b=FPevmPiBYNs386gDBuCVtOU+n/PE8918/glJC/+ri6StunEkCoMR7J6Rcs2v0Nm6SJdp
	 eEFpeyPxrB9qG5JLxTUW5U/F1mQaY97Id+tIMPTfzlPfWnIKjeaAIE0kaSRrdNCqaPmxo
	 pzY3d0pJyKmMpkyVbNHNrzBT3ASnl4S6yZj3D3+NNc/dmqzWqOXSeocAwzR07U0Qf1jJg
	 uxUcE9SIwhb9/1bnh/zeOeNWnsve1QZJgUehaf59rwa9SUbsM4eXzvwwXooV+BuCrbr5D
	 Z6cW72AiFZsBA2KUtqEcRG3ohkROjFEBTA+u9GPxveRDIAsl1IGyY9wbOsVSh7JNYWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=jWqSDS5QrfBEvJnF0K6gmu08YLuSaolCDSIu561LoPixxr2U8tpatZXrvi8pS0XQvWOS
	 mrfGSnhlO4D86h3Ic71BwmW+U9b+iVTTWTdz1p3BIdSFuOqwLpe5cEFx1TcZT4nJK35SY
	 0UHTPT2t+giRz5D1lw84vbp7C4ebeYLE+xCq25HMO1nnnIx5cjGJ0aoIhzbJCHq32m+EL
	 Uxb7jJRC44aL0V6kFAqc5pCAJ/udidryb8h0Zt4f5gA+DazMN77Kck5WxWDnGS1HB8ZkO
	 XApXI7HDeaS06LPGk5M8BuWCmyS1kNDMQIe4TswmFtCJfVuvNTe3RJ5IAEcg96zFbrA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197056;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pFq9DKndwexh8fT2wvpraHdaD0o1WTgcJAC/6kogVlXCkXCTyuNLaK6Tvdp/srzp6
	 z5RoE3ajE31zaU7MmML6aiKjeN34u5AOAUIgh4L397Wy9fzX4N3vKdrkE8BsYnoPGO
	 26d2yV1ZNlzLDffW4Vi9PkzSOrLwjbJnSB9u3CKhs3uVWYQStf2TOr7U+vVoKWILRU
	 mrL2GOAOzLD1n+awoMT7UJhDyKL5lru4jHV2PaANkwI4nKb9yfKwixCK2cEIM6Na5+
	 aeKBr42+mNFiriSzzAK+M7LQt52stCzkElC7e6mbBY4453COG3nlcTIkmT28P+ctBy
	 kZwXefaAGHyTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A5DC80DD1;
	Sun, 13 Dec 2026 21:24:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A28A3372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:24:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 886F540087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id idO0OE7LajO0 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:24:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B8491400CD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B8491400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:24:14 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 9C3B15FFA3;
 Sun, 13 Dec 2026 22:24:10 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:24:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:24:10 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>
In-Reply-To: <20261210223840.3536640-19-james.hilliard1@gmail.com>
References: <20261210223840.3536640-19-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <ba6ccdedbf6162f23d8b06199411297c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-parso: bump to version 0.8.8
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
