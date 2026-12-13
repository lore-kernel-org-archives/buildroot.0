Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D094D606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=InhFqehs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD58180E31;
	Sun, 13 Dec 2026 21:38:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ei8V_HW0svhd; Sun, 13 Dec 2026 21:38:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F24BA80E4A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197931;
	b=F9wGiFdTsypSgrs4DpVJv/WN0YeKra7GrmyMUFOjdYsYrh6XdHIO+JeQtoULxudkR/qx
	 RCq9RI5MV0WdIH//SsgFYaiO6hAX/cs7MOJ+IwGpRQy4/HiYWGQ4r8MXKd+EMWzuOIyDs
	 9utJ2xIGGnmQPoSzo6awaaE+MidtE6h/oa9xLnG2RLRGtmnWzxuA/Q9lVSqu4EJFuOdzw
	 BN2LIBiQnlBeN4vzyL+DCmkAg6GTfbbeiZ9KWoHB6x5B/c/4TfUwB3i68EutaBCkNvQ95
	 BqFyteBaUBl68ryfWEwpALxZyGCQ3XAMza0kDmKPxYjbmVnmH5Zr4jKZe1VxK7v1iZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197931;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=s55aEIKR+0f94mRo6wRLkrLfePLU+TvkJHaDCKfRKQc=;
	b=aKiWzqB1WjnBKJ7mZsGt9+zErz5qdGGfYZLEf2zL23iCBLjuB7+n7IkRSslhD+UNUhlS
	 TNHqbvvTmI1Pr7IFpNOEd1cahRvvq7vladd9ZgLJV/3bivwNjXemGLl7LxkcfG+CoaSPl
	 ES5cdPUpQFiRnNPLG7aWWvg6/QcFqY2AdDj12InpIaByMqFwg2rEHYa3x3lFZro2tqeES
	 Hjydx5hFy77cY/l4X5VEm2iWWWLa/foQY2EwaBP15GqeCiRFutuVk6TYk6rskT0ALvUNx
	 3t3Gb/JCvywqZduCSLEUVet3mxntMqnb/6O61bcdmW05z9D0+8pQm25enHn/cKpCD8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197931;
	bh=s55aEIKR+0f94mRo6wRLkrLfePLU+TvkJHaDCKfRKQc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=InhFqehsf7S5aU/DHVWiWEbq/IxQlVU06jzTDusGg+3tptFriFAbnXj7wv5/vdmd7
	 vInCY6JkuB2Cjd0iLpsSvA0nN/mI/idAQt0qFkvNqK+pVa0npEbad8DZ8zsAy9PxZ8
	 M8x0GBz7ht9K81I7ewf5/8trMnpUhk/0/3EHUbca02Y+i4wFq0XJ1bWntBJnIn9Xwp
	 ajUeNgziNx52H1hV6nhML+BWysqtbtpXNGzWuheMIVnnGtZ1qlscqYRqIpB+H2RUpv
	 1Qsp3IVGUx7ekmWb0i3l+dX39vRKZXm94A21rFKwtgFH9ZvkXeJY+OlVyl4BkgvM8Y
	 HAJtmeKWqFXcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F24BA80E4A;
	Sun, 13 Dec 2026 21:38:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6834D25E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5A0F280E4A
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JUxB-dwvEBaf for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:38:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77D3480E31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 77D3480E31
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:48 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 79DE3780371;
 Sun, 13 Dec 2026 22:38:45 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:38:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:38:45 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211171130.3630445-6-james.hilliard1@gmail.com>
References: <20261211171130.3630445-6-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <a5ef749bfb3bb53240333d35200cbb2a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-uv-build: bump to version
 0.13.14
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

On 11/12/2026 18:11, James Hilliard wrote:
> Update the MIT license hash for the upstream copyright notice change:
> https://github.com/astral-sh/uv/commit/5e89d263339f0f428e0c704d670092c9d10f07a2
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
