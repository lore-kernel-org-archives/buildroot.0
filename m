Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0B5606A331
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 20:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QYgTd6gu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5DE32812C6;
	Thu, 10 Dec 2026 20:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UuL79GtVhik4; Thu, 10 Dec 2026 20:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7745A809DD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796936241;
	b=Eyj4DBo10scVkRSqVN03DylsfoRQrF3br09Au4KZlr47ZfufKovJqooFIOlIeE/A0xFE
	 CffnTBNviZY5u4LHz3+kJu2BV0236Bi8fEl+pfv8xmJ57UxgIY4nYtU8yM6X1UlEyeDSO
	 NdDe7J8NFzMxd9SPja8XU5t+ZHmRRdHGPh/q+WSThJSVorD72kB8wqS+cdytOKemkiSVL
	 YTTLhyRUes/zz9vQ7qbB9acISMWwUWllKPqPUi83JLam4fcSueMhqOlAa7VbHU/n7C/cg
	 Oyu9PxQLx27HOB/uMI6LbkerZmVRJ/FCCF/I6Vz3FS/6VZBYB/7u1xiQUP7geRLfzAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936241;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=BTbgeNrIHIEEdjub93NEyos8iLHmq58QlBOB+ecve7w=;
	b=hcRRBXNtIAjHWYflK9LTj8nQ7Wzv0/Pre1YExG6ZO3/W1wv9qvPHo6MpHBle6qCbeNnU
	 1rTBM8GQNEjyFMvFYq+pAhfnAE1fQHPPzqwTPSdc7qJy7+rgVXiFs2b968XJUtFNVOOZX
	 5ZgjeK/7kngcT7vnOmciMxXD5eO/7lSViIYNjatP+JI4tU28xdpWl8dPVaBuzYZtazCjr
	 DeDZBOADTh4BKb/a1MfCmG1ujI9xB0IKMORXJn+oOfOQT9AYhoVx3/JeNsw8xk9DqP8Cm
	 q3ZgaZlNj6hQ5TRd7+fppb2IBBogUZF7RrD0uoBket83wUdiP3AoTp4vZpiLuVN7+rw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796936241;
	bh=BTbgeNrIHIEEdjub93NEyos8iLHmq58QlBOB+ecve7w=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QYgTd6gusIyrQzjF7Pc/e/9yyXdM4UvM/8dtTJYQUfBUALxz3t8mfyKzT8nUVjRlK
	 60UPTPVtQMMRQhrawu4iE/solP5JMKACNwEGGoNusN4PmFxmGRohTZBW/UunT2ix+R
	 eMo9PvTcZJdpAD4I9q+hcu9LGEDAyXfz408m9b/dsAPguYXxKXyM+7PPYdUWIxH+Zo
	 tjH8ejZkpJ0qaQ0fr8U+hQWJ4cKdqXeYlhM7VIeY3bXGPect2OdRIMuxjSRjMcPKhX
	 jAEppHlJ+bz25m3nWPzbgTewBCmW/T11KojRfJYJCFnxyGb+mxaTfRKbEY9pFZA89c
	 DZbZZhdlGsF3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7745A809DD;
	Thu, 10 Dec 2026 20:57:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E5C8A364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:57:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC1B081F1A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HvN9iBos6SqW for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 20:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EA26A81F14
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EA26A81F14
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 20:57:17 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 8A1EC78035B;
 Thu, 10 Dec 2026 21:57:13 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 10 Dec 2026 21:57:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:57:13 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261210093442.2993-3-francois.perrad.86@gmail.com>
References: <20261210093442.2993-1-francois.perrad.86@gmail.com>
 <20261210093442.2993-3-francois.perrad.86@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <fcd18398e1e32c331dc6458fc1cd7426@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 2/6] package/lua-bit32: add support for Lua
 5.5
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francois,

Thanks for the patch.

On 10/12/2026 10:34, Francois Perrad wrote:
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
> ---
>  .../0001-allows-compat53-with-Lua-5.5.patch   | 31 +++++++++++++++++++
>  1 file changed, 31 insertions(+)
>  create mode 100644 
> package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch
> 
> diff --git a/package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch 
> b/package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch
> new file mode 100644
> index 000000000..db8ec9834
> --- /dev/null
> +++ b/package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch
> @@ -0,0 +1,31 @@
> +From: Francois Perrad <francois.perrad.86@gmail.com>
> +Date: Tue, 8 Sep 2026 11:31:42 +0200
> +Subject: [PATCH] allows compat53 with Lua 5.5
> +

"make check-package" is reporting the error here:
package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch:0: missing 
Upstream in the header 
(https://nightly.buildroot.org/#_additional_patch_documentation)

What is the status of this patch?
Can it be sent upstream?

> +Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
> +---
> + c-api/compat-5.3.h | 6 +++---
> + 1 file changed, 3 insertions(+), 3 deletions(-)
> +
> +diff --git a/lua-compat-5.3-0.10/c-api/compat-5.3.h 
> b/lua-compat-5.3-0.10/c-api/compat-5.3.h
> +index 4f8e58e..64b3a8a 100644
> +--- a/lua-compat-5.3-0.10/c-api/compat-5.3.h
> ++++ b/lua-compat-5.3-0.10/c-api/compat-5.3.h
> +@@ -399,11 +399,11 @@ COMPAT53_API void luaL_requiref (lua_State *L, 
> const char *modname,
> +
> +
> + /* other Lua versions */
> +-#if !defined(LUA_VERSION_NUM) || LUA_VERSION_NUM < 501 || 
> LUA_VERSION_NUM > 504
> ++#if !defined(LUA_VERSION_NUM) || LUA_VERSION_NUM < 501 || 
> LUA_VERSION_NUM > 505
> +
> +-#  error "unsupported Lua version (i.e. not Lua 5.1, 5.2, 5.3, or 
> 5.4)"
> ++#  error "unsupported Lua version (i.e. not Lua 5.1, 5.2, 5.3, 5.4, 
> or 5.5)"
> +
> +-#endif /* other Lua versions except 5.1, 5.2, 5.3, and 5.4 */
> ++#endif /* other Lua versions except 5.1, 5.2, 5.3, 5.4, and 5.5 */
> +
> +
> +
> +--
> +2.43.0
> +
> --
> 2.43.0

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
