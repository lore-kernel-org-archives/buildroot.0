Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B94606A32E
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kgEryWvZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E72140A8A;
	Sun, 13 Dec 2026 21:29:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0q-VrEpUSZpP; Sun, 13 Dec 2026 21:29:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5494A40612
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197375;
	b=LZEs8+G5x+djvLeTG9zQvzn8jMNHkGFZ2egGA7/dlPhzaukk9upHjfB9jy45sGxx0/vB
	 NJsAmDqLaDd7veG0TbLufNOWQFn330MAAHk92lh5v4kaW0oLq35yEcyeqS4eTqpcIsA4y
	 3gX2Cq9vNGrWSqoY7LAUtZs+lheGMhpng6+mQ4Wr39VrOMDgHPGDN8neVvDzMvHwnOtsp
	 pW5sPASFn+wk2cK4gtxSTvaYEhpOvuRPk2l1o7nXKMtEFNZKJ0gFtsLkc2WIG5YkqC29B
	 nnCfySw2nAlaReKVereZrmJBK/UBeBJE5kHEvszo/JrsbbZlyn1AOM0CqtIe5Vb2S9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197375;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=KE4pK5mQqM7QdjVTLx/wamXvVR+A1QKDr9PP7wko/8IpiiqWuMgrLXkvH3NM0qiB5wix
	 OEHV6k9Ezid/pRI5mVTlCqfAUVOukQBTCudw5vcPrFI2ap+MH4ViXdTvEDZ2HdFDoDNaP
	 4gl9p+yh+MogtQuTkejZ5j/KaaKbGzqatYRPJFnkhK/tu0pNePh8Z9QSxq3xl4/hHBEe9
	 EV/LeHSTYEsyCoArZ7qf/wM6hDSYkSqm0jU9fvXJeUjl14Gc32BoyRRbvSGcQxuHCqhKn
	 GUAC+x8S7JQ2tPYKoV/7DavMYziLltDk+JT1dXWw6rdOi2PCbxP+ao/p+xrwiPhDo7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197375;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kgEryWvZco0CLI08LTsRmqBhaUZ1UJBDsb0Beq9lirdTJ0rGuXjw5nod8keaC55px
	 R6FXJXLCprlrZiWQJMhwbPTAg2mAMO0h8fI7fi0JolsLkHPaj9V4TlZH8KV12iAaws
	 dmYMt4Fn76acINRpJI01xKr4SI4E0CnUlfvJshlNKc6qHhWfeJRISkS3jFsnIEg4JX
	 GEuk/NmZ41891CN4KZKN/AsoWvBdjmm07kWEgbifYauAquB0gDbhGxdsxrznvAHB+7
	 yZyA9Jgy/CL3db8BMGHH4O1U+yXxi1UsHrpE/NP46ObDGmFTjc8eX60h8Ts8TjLqrU
	 SWjFNkn8pa9iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5494A40612;
	Sun, 13 Dec 2026 21:29:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C25B372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:29:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 51FE780E1A
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:29:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uODgLYfon9ts for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:29:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADD5E80E16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ADD5E80E16
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:29:33 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 45C202003B4;
 Sun, 13 Dec 2026 22:29:29 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:29:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:29:29 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, =?UTF-8?Q?Fl=C3=A1vio_Tapaj=C3=B3s?=
 <flavio.tapajos@newtesc.com.br>
In-Reply-To: <20261210223840.3536640-34-james.hilliard1@gmail.com>
References: <20261210223840.3536640-34-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <fe74614e76dfa0acc3383071be3d06ca@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-sqlalchemy: bump to version
 2.1.10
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
