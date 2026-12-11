Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B75E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 20:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ptmvDvrz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 403F840BC1;
	Fri, 11 Dec 2026 20:57:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HtvKN4piQmId; Fri, 11 Dec 2026 20:57:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5136F40C17
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797022620;
	b=gAU2yVWnxJvFD0DL16b6aIFJqzG5tUw7ZgYie6mmzt0gEZ0VodY2+uCbjphGkUKWlX4W
	 rQWrB2E7NmwZekA3CBeSf4ePI9DlLzIUAgI0baLlhvXity+pf8vjZQPbDrOXoDX9U8Zym
	 5ozfJPQfTBJtB/bncG9mn5hPFWmtw2Ze5G3CoXKYIcWnehDvxGSNAGIN6rdZWalOHAWqp
	 1YeH8rNRupD8iM3niknCLAwQafomF9X+hyQ1qov9hOzYZwfQaGwWIU11GS4tz/aBy2b1n
	 2aCgGliQIWSwUD1cxgvrK/Ex/QKt6hZXWfadxXDhThFhlbxN7YrnMJNBotNHvd0mWYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797022620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=H35YJh71m4/TTaPKNW3t6mRVAOdp7bE5BjeRpaHO2Lk=;
	b=m+4QqrN6rBVIJa92FU2kxqVWJMhr12xCQ4z4aUyH2ie1BhIXajQxs/knD/7mvHifw8Fg
	 5T3DWijDZZSWiCfI3J2rGnnFn5FevNgEOQTip5HP0cRTqyd/XKVakbKKxNz4MUZ4NGJb0
	 wkr0176Og1J7hwSeRO3iXyVqFGcxR7Z8tY8W75d4lnfKhbVQ7A/aZydfXLAtfXw6TUKAq
	 2dOM/O007dvWaq9wIbmxwMUQKGNeEQXdE1quSQciaZ/4Ohh9s26ufKdUVB4ymu0jIJq3m
	 VxyR77eC/oiM5srvYIicBzFz+oPVoicfHnJwuVVYi9HfpB9lc3J3F6dXtkvGgV6jHGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797022620;
	bh=H35YJh71m4/TTaPKNW3t6mRVAOdp7bE5BjeRpaHO2Lk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ptmvDvrzOwdOI6rXFEs3seXYEsHCFv0XtGRgbV4xr45zyQjeOPi9dP5AkpQaM2hQm
	 bNnNYeJRXgnHSULrJoggipBDBxUGMJ/E88NL+qGx/XFdnt0J19makX9oI0R/ZlU6Ag
	 U+NuNbuJ6Xfx/Ot/MLYI4C6r4m6Lc7kBx0Q57qIGQnZXs0jOb6B5WsdfCARel2nuMo
	 C48d1LBEriDwWR2AnYszFLMYNkhmjfi6NIS38UA6f3Tj3K6NiF2QbMxHzOnq4xUfxO
	 40ufHlT10t8zMF/gXVH7SnE1j+EGhEbh7MsazUcrk3QAo9viNGOIri2uLN3xsSGqii
	 zq9l4e77+FsQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5136F40C17;
	Fri, 11 Dec 2026 20:57:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D6FA91BF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 20:56:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C905A4042A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 20:56:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yNOzpR1FpJTz for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 20:56:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 301E040111
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 301E040111
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 20:56:56 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 5AC132C856F6;
 Fri, 11 Dec 2026 21:56:54 +0100 (CET)
Message-ID: <5c592eae-1fd6-4595-9df4-40f021dc4659@bubu1.eu>
Date: Fri, 11 Dec 2026 21:56:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Yegor Yefremov <yegorslists@googlemail.com>, buildroot@buildroot.org
Cc: Daniel Lang <dalang@gmx.at>, James Knight <james.knight@collins.com>
References: <20261108201347.3052372-1-yegorslists@googlemail.com>
Content-Language: en-US
In-Reply-To: <20261108201347.3052372-1-yegorslists@googlemail.com>
Subject: Re: [Buildroot] [PATCH 1/2] package/glibmm: bump to version 2.90.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/8/26 21:13, Yegor Yefremov via buildroot wrote:
> Since GLib 2.89.2, GEmblem and GDBusActionGroup are final types
> (G_DECLARE_FINAL_TYPE), so glibmm 2.76.0 fails to build with the
> current libglib2 2.90.1:
> 
>    ../untracked/gio/giomm/dbusactiongroup.h:32:7: error: conflicting declaration 'using GDBusActionGroupClass = struct _GDBusActionGroupClass'
>    ../untracked/gio/giomm/emblem.h:31:7: error: conflicting declaration 'using GEmblemClass = struct _GEmblemClass'
> 
> This is fixed upstream by commit 00508a702de1 ("Gio: Emblem and
> DBus::ActionGroup: Don't derive gtkmm__Gxxx types"), first released
> in glibmm 2.90.0, which requires glib >= 2.89.4. The API of the
> glibmm-2.68 series is backward compatible, so just bump the package.
> 
> The license files were reformatted and the FSF address replaced by a
> URL, without any change to the license text.
> 
> https://download.gnome.org/sources/glibmm/2.90/glibmm-2.90.0.news
> 
> This issue has been present since commit fabeb8ac213d
> ("package/libglib2: bump to version 2.90.1"), which pulled in the
> final types. It is not part of any release yet.
> 
> Fixes:
> https://autobuild.buildroot.org/results/7eca302646c5469921b1699d579198ec95cf9276
> 
> Fixes: fabeb8ac213ddbeb182644c8f4324d75b35ddf9a ("package/libglib2: bump to version 2.90.1")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
> ---
Series applied to master, thanks!

I've actually trimmed the commit message significantly[1] here because I 
don't think the internals of glibmm are relevant to our commit log.

This is a package version bump, so mentioning that it's fixes a build 
issue after the libglib2 bump is entirely reasonable. But the internas 
of that are not really relevant here. They are in the linked changelogs 
anyway.

I added a Fixes: 
https://gitlab.com/buildroot.org/buildroot/-/work_items/197 tag to the 
glibmm bump as well.

Best,
Marcus

[1] I actually forgot to annotate that for once in the footer.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
