Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D1E606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 20:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fgROMg3Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34722404EF;
	Mon, 21 Dec 2026 20:13:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WvnIrS1gSiRT; Mon, 21 Dec 2026 20:13:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 67E0440500
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797884019;
	b=D5Mt1/3GmcznvqWGkRy1dTkiXEwRhFwrG2PYmjY27wK2sSi5/fEs+haMj+r6NZ8vfzhb
	 u3+BlEIamQbIpIuD5Ywzn0aB2amsjfpGbFfjoGEOmwEcZmzZju9CX1XLs7UtRXYVJ6Kq+
	 1ppf3gvFND3vQM+TBaQHq8o8+u5muIVoEszqcajgJCG5FzkMJM0la5BR8cV7Acm+GKs8O
	 3/+tXj5F9apDbR7aK6Tuvj/GEzU+XCTvc0oaU0URydCUkjr6LA84GbVBQLfvPmEyIHSci
	 +WfWZxxKBBBmaAkRfQBFha8d4OKLqsTtHyCvE6DlrkjUuh1vPJCAx+YqJW4JhKxyrDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797884019;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:Cc:References:Content-Language:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=ACAByuxQK716OpuDzSbfXEXMPYH2HM7aO75GMBnCbY0=;
	b=GiAefEcvpo3/6j9UvxvjUwXtKVvSTWbftOMta+i7PcAveL7i0q7Lyk6LsYNsaq/Nz1Ar
	 7lXW/KfRyW0NTydsXJveINy2jPJgl9+Q5Bxmem3pa4yiiUqZoCN9puXYEX8uhRN6gqbpy
	 kIbeOGB1NmtpZJ0iIPY4knMnp27cN+GuctRGTSQFhNeM5wv/cEOgiE4ufANr06zzB/qpb
	 iPozrQ5TZpmdzKAh7Iqu2HpyYMPLCCygRxOx2x6WR7Z5rLmC1X7tzzKq5xdovqyJHrHNb
	 92On1c8ScMzFCl/7cWtwdZr3r0prmN19GqxTQeFVlT35Ott4ylFgw1fN+4JN0bN5mEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797884019;
	bh=ACAByuxQK716OpuDzSbfXEXMPYH2HM7aO75GMBnCbY0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fgROMg3YAVTdHz6wYmjBHx3E9sk4jmUiUgTTIFwPhIbjcD+igAMaEiKmtPtO5SyRo
	 7DDiHXvGC2rmvhJwpLA4PvCbQyytfEVWW6KrW4ngg52FJZeyeeeZCy+0BYi7OsdWwl
	 ejL+g/POHeOgpJNrqmylwivl4S6kOwGGU0j6BSQ6Hgm11H5RQ4ie5c6Hu2qKTwLw86
	 OHKXzh/ET2AX0zq83zX8q+yMbg68Xe4HAPikg8s02bFvCuZt5+6GBRSkMZrpRi6ZSx
	 mBvvsza+5K1+SBLgrywec7kLhUgV4OKWIckFdlvM/4g7lPuzQPLAeCytwwI5PwOldW
	 2i0ldXWPOEPJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67E0440500;
	Mon, 21 Dec 2026 20:13:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B4A0105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:13:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E1EB4404C8
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:13:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SCIJgb8fiCog for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 20:13:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CFC0540422
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CFC0540422
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:13:36 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so35548766b.0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 12:13:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797884014; x=1798488814;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WoTyye8Im8PDCIN7xWrOtvf/EFdfKc7d8kZ7smgCLgc=;
 b=EC5bLDwQD0Kll2S5N2ffjUggDTDVHjyMPAVS1aHMPjZEk3WNgr1JZIq0dPyKROhUku
 y8WsZu4ByVNMhDPNaqrdqFE+n704ivYL9fuxdiCGlzjuiznBiiHO1QaMjcjMGmMDfDd2
 bkMEHrZC+v57yRF8y/+l2rhORf2vIS/S1X/IdkINfqp6y9cFo2KRHWAqNPYtd9Vb+oOS
 uBNHC7KGY+aHEpb5zYjhi2Tsedyv0BqcsPFavXOYXg3vHeeCaeGc0WuvhpgnCKWO9VPb
 cH3kIi4xtCC4o2D5qm/BSzot6gEmPrQOerc+mjExNFgq10yq0BsbXSGwiM8CUK7Pa8jD
 hieQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHUwf+jZrnOWLrbMuwR9VBo7J2hqjQ/qDgW6NsHnCxpp/dPJLkRvXtoX5LVC8aoc3IGadsckRRtDDQ=@buildroot.org
X-Gm-Message-State: AB4q+uEu/4GUr6BibPN+tQQxACzj4u282aNfalIGrNv73rzjE7GYGLI4
 MxkqzmX5hTsvvSPON+2yPocXmVsDZJw8AN8aX8J5P00XxwiPGlTAO7t/ZOesi66sdnM=
X-Gm-Gg: AZFdTZdypzEH9ef0j62ie2G9W36Tebj/KgR9jpQYQHooln/rpqKcwRv5W6oergn33ZX
 +sZNkXqnChw8/FbD9SEvrZ6ykGyBYVlyUarLnK1gITOc4SGeIuhLl1zVosxF46D7bVyR30QsaoG
 n7cs6rDrp9JhF6BKqDI1J5zhB41VB87pc8nuuYMeKoTpb6sXDNJuISpYsQLo+7a3giH1QqsipyU
 193YiM5Od0nlfB5lPjgY02q8Xa3sez6lq9NkHotkHM+IrF4eFynC4IAk3r+Dt2vUGFaYInp78Sl
 EmY+qPGjbEgEcApbC6cUo9sOCmPGcYra3NvAzxwvfVWV7GExVTZQTGNBypI3xqlyHc/XIaLmp1y
 MxT6Nv6KXo+VmOvw1k2a20vAzE7N7FGwvS2TlAidw93zu1bXkMl2xXTlfTf8uXJeVi6J+jaBCEk
 f8TLDrUfJi6di9CHP3Me2Djn/teeKUxLdKtOfJFE0305+lw0+qDIEIvjUTkEA5lu+ykw9Y4Gn2J
 IQHqpkGcmU3tgDwVJEC2lPnKBAxT0dLA3FosdlD3Qxst8G2/SFkUa6XmZnvu5DvG/CiTIRw7qiK
 WKjva0ZS8yORZbt3FdLTWKGarQRHWfQxmJZnyy7tQzYPqDkRd5yzV/ULT0EbsbjHmMYuM1UaA0h
 OYEtLoYBYmYK5Ujgxuf6DP/T8bG+bnnUCpA==
X-Received: by 2002:a17:907:3e85:b0:c59:9c02:18b5 with SMTP id
 a640c23a62f3a-c59e126d140mr87979766b.11.1797884014051; 
 Mon, 21 Dec 2026 12:13:34 -0800 (PST)
Received: from ?IPV6:2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a?
 ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43f789sm189173966b.12.2026.12.21.12.13.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 12:13:33 -0800 (PST)
Message-ID: <ebfbe78c-6e21-42a5-bf49-0ec7b141de5f@mind.be>
Date: Mon, 21 Dec 2026 21:13:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julien Olivain <ju.o@free.fr>, buildroot@buildroot.org
Cc: Lothar Felten <lothar.felten@gmail.com>
References: <20261124194926.1160092-1-ju.o@free.fr>
 <20261124194926.1160092-2-ju.o@free.fr>
Content-Language: en-US
In-Reply-To: <20261124194926.1160092-2-ju.o@free.fr>
Subject: Re: [Buildroot] [PATCH 2/2] configs/imx6-sabresd_qt5: remove
 defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 24/11/26 20:49, Julien Olivain via buildroot wrote:
> It was decided in [1] that Buildroot should keep only minimal
> defconfigs. Extra demos could be kept in board readme.txt and/or extra
> config fragments.
>
> For those reasons, this commit removes this defconfig. It also removes
> .checkpackageignore entry and readme.txt sections referring to it.
>
> [1] https://elinux.org/Buildroot:DeveloperDaysELCE2024#Rules_for_defconfigs
>
> Signed-off-by: Julien Olivain <ju.o@free.fr>
Acked-by: Titouan Christophe <titouan.christophe@mind.be>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
