Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263A7606A337
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sB4b8384
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F1416067E;
	Fri, 25 Dec 2026 16:31:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EaAsSiMK5dTR; Fri, 25 Dec 2026 16:31:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8590F6062C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798216309;
	b=jtSnAb9iaza4z2gW7gN4WuvmU6xN/ZvlpCqEIpU/YP+7Ry31dO7agcDpg+APG9lx9JT7
	 UiTChKnIGHhO9PNKMHzUQ2XntD3xZE3uuknkvPa0GoLhQvpDku1/kIcwmKwgEScJ5DUJG
	 1MoLwXVOOieLEbpDtEe8c+iA8cmQF/hr/dWmxcE+2UbtHSATUdN8YlRO/uCCIfyJSFWkt
	 NGf2nbINnauheZTnfDEECyLYuJ0mhPID13LNKv5sJy7j2xj5iVS/8FuCmB4H/m85wwQFo
	 Vlfn/eOeRjVT6/mpYt7tUQ43nSfnudyVYRL4uQUFkr1u+HY6zSCMwwHU+E9Y5JrERog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798216309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kWow4UQNBtDefgneRLaDvLPXNm5v6vBkSAr/Ygs4OVU=;
	b=NOF2mU9CHXGt9/QcmfIQb3lTiS4hcq3Y0FHhimvDK87PFjHGglGHtP0U8CFH7BvCWreg
	 W3hQdPKNMGlOqD23ieohDTtrHEYNM9BZC3QWDddq6NTt3K1oMHwjw6Gl9supYMgrzjkCY
	 1/b+xrbGwPvVKoioFxw1Pqsv/ESp7sGVe0UksI4CiS/1mNOIbGfvAyOJJVJcFKg+MDAGF
	 dKx/Oe/RpjIsEr+UDTKWH2gonZ7pPRSQC3T5fmOe+wmMt/Mr+Y5puj7or9hl2h2LcX+J9
	 vidnHmYxNBQuDN7NLqF/3Vub6vYtLt+XfNF9YG0GeYuncGdJFwu/EuFad6QYcFxPqUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798216309;
	bh=kWow4UQNBtDefgneRLaDvLPXNm5v6vBkSAr/Ygs4OVU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sB4b8384lQBqhteOKDIOEUQ+Bfq524/cQoGEdNS8jUoQspwSJ4LotB41t5szoAVzF
	 S4e2UaeuHyhMyDv0e1lpsWyT4i+g8hXaGebYqOs6Hlh2Nri+9PWaXR+LIyiJ3sq4DN
	 /MFgVOuonDrBgFtoNkVjEnGKoG6kfzGcg+ukflYlH6IChEQBWpPrsODZj55ZLxfrD/
	 ssBxM9sB5dq/g6TbVImgAQl5yZvnxbDDLQ5GemV6BZXchKp70tDYkdkJqcyGSTQGhg
	 OWCb/Joc+gvmqLbZ94VOaPC2srmtIoiBzdDjR9rJudpWZVjxdI8iqvrZodKaCA+Slh
	 UgJ0bvKp5hpsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8590F6062C;
	Fri, 25 Dec 2026 16:31:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C3BFF22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:31:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B524B80A84
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:31:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X_ccjKE9N4B0 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:31:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 46A1F80A49
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 46A1F80A49
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:31:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E8113C0D636
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:31:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A88FA602EC;
 Fri, 25 Dec 2026 16:31:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9698311550051; Fri, 25 Dec 2026 17:31:41 +0100 (CET)
Date: Fri, 25 Dec 2026 17:31:40 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <ay6aT_eUNkH70kqj@windsurf>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
 <50cf3688ccaf150cb81e1380a079dbd257e66e0a.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <50cf3688ccaf150cb81e1380a079dbd257e66e0a.1798135259.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/11] package/lua-iconv: store conversion
 descriptors as iconv_t
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 07:00:50PM +0100, Giulio Benetti wrote:
> +-#define BOXPTR(L, p)   (*(void**)(lua_newuserdata(L, sizeof(void*))) = (p))
> +-#define UNBOXPTR(L, i) (*(void**)(lua_touserdata(L, i)))
> +-
> + /* Set a integer constant. Assumes a table in the top of the stack */
> + #define TBL_SET_INT_CONST(L, c) {   \
> +     lua_pushliteral(L, #c);         \
> +@@ -69,7 +66,7 @@
> + 
> + static void push_iconv_t(lua_State *L, iconv_t cd)
> + {
> +-    BOXPTR(L, cd);
> ++    *(iconv_t *)lua_newuserdata(L, sizeof(iconv_t)) = cd;
> +     luaL_getmetatable(L, ICONV_TYPENAME);
> +     lua_setmetatable(L, -2);
> + }
> +@@ -77,13 +74,7 @@
> + 
> + static iconv_t get_iconv_t(lua_State *L, int i)
> + {
> +-    if (luaL_checkudata(L, i, ICONV_TYPENAME) != NULL) {
> +-        iconv_t cd = UNBOXPTR(L, i);
> +-        return cd;  /* May be NULL. This must be checked by the caller. */
> +-    }
> +-    luaL_argerror(L, i, lua_pushfstring(L, ICONV_TYPENAME " expected, got %s",
> +-        luaL_typename(L, i)));
> +-    return NULL;
> ++    return *(iconv_t *)luaL_checkudata(L, i, ICONV_TYPENAME);

Maybe this is correct, but I'm wondering why the error checking is
removed here?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
