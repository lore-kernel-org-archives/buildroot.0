Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EF3606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 14:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QVC+AKM5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1B99408A1;
	Fri,  1 Jan 2027 14:12:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nYMLTe0cGeTP; Fri,  1 Jan 2027 14:12:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E5DA0408E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798812725;
	b=o4lqE0lWoNN9g63dZmFS1MOg+qklSMYYWBYjHWU4JIBKDDco7P238SDFXxZ9ic9RrwIv
	 4g9YqWIB0piI2Hr5mxcow/dSkTj1kW4SZPgNgjE/Zn7sfIMAMBk2r4531MqcG3c2dRiDO
	 CeXNRiHSXS9TMl5A7CIg6DnfYVGvppJnvkMM5qQygDWZp1KvbwNIJ9MUriR7DdlN5JTzR
	 3w+TNNYVg3NjCoRiUPZuUyPKxUuca95uCfb+glkVg1OzIKstZXyXH9fWHDnORaNq9l78o
	 kiOicNZCRX9pD3M5tzG2HuCOJDNVCrA6lumTbiZPrBRJAqEkCLYgtDTtxUndnj6nzZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Md1gANIF5ijlw/hgKWCtWlc7cwaqvqWCgzLa91QSG/E=;
	b=Jutfxi/UVCcTmahaWpVh4k4X6s6Tskj8IT9Nveh208BhoZ5i8HZEetSNpWaIfFFwvyFD
	 71QpxTh8YQClU6Dki8+EAFYQIBOlea8UAI0NLxagQ1RxH48ETaCJ94WvYb0QPIDZo6bER
	 hF9NDddPM8h0G+IYlhI8/CSJ12sV999DgojiFDvjt8s/aCLcHLZqWtWvhFmMjawaOfOnj
	 9iiLSgod6F3Qy+dGKjGU1OlnTqajrzTN54fcSJsEP/rRbiO8UbJCusFkbWKBGlqZjpfRm
	 BVrPMugJ5yEDJncE1LXZPoe0UMytzMuU7o3kLNSpVew+jViDcmQwCbD31NJDrIiY7+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798812725;
	bh=Md1gANIF5ijlw/hgKWCtWlc7cwaqvqWCgzLa91QSG/E=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QVC+AKM5VHe3T5Gplh+F2HdacLX7rpbCXYu6EkL26k7H1LcvJOi6SKtsibKcHZl3j
	 TEM4YBmeh0WfGX+SX0kUtg9UfLuGio/8CRRnxBaHbxs9jdPRPbbIOXNP0ko7Bk4dAX
	 BxoDDodG90Mk+ctH7kiUfj//Q3v7v2EUBxBKc3cpysw/EbZEG34VztaEwKOXPB77XV
	 2s9wA7nNEnhhzpBnw5jDm2rU0chU6B3tBUbQNVGCpegnA8Wgcxqg+atrTbkEAxdKjB
	 noeCvCYzflrhs0XYI5GL2HtyUcfhmIFzFB9KstAZrukAzKG4CcHvKHINC8/ZZzqUIE
	 OM/muf1WlyfUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5DA0408E3;
	Fri,  1 Jan 2027 14:12:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F185BD5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:12:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EEB5B8071B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:12:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1-wM_SR-Ven0 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 14:12:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CF589806AE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CF589806AE
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:12:00 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 23E87B00535;
 Fri,  1 Jan 2027 15:11:55 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 15:11:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 15:11:55 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Thomas Devoogdt <thomas@devoogdt.com>, Fabrice
 Fontaine <fontaine.fabrice@gmail.com>
In-Reply-To: <20261231162210.838497-1-thomas.petazzoni@bootlin.com>
References: <20261231162210.838497-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d4a004442e6ec3e9d1053359bdbfd594@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/libglib2: fix cross-compilation
 with introspection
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

On 31/12/2026 17:22, Thomas Petazzoni via buildroot wrote:
> Since GLib 2.90.1, girepository/introspection/meson.build prepends the
> build directories of libglib, libgobject, libgmodule and libgio to
> LD_LIBRARY_PATH when running g-ir-scanner. When cross-compiling, those
> libraries are target libraries, but g-ir-scanner runs on the host, so
> its Python process may load them instead of the host libraries, since
> they share the same soname. This causes build failures such as:
> 
>   ImportError: libselinux.so.1: cannot open shared object file: No such
>   file or directory
>   ImportError: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.43'
>   not found (required by .../libglib-2.0.so.0)
>   ImportError: .../libglib-2.0.so.0: ELF file data encoding not
>   little-endian
> 
> Apply the patch submitted upstream that only prepends the build library
> paths for native builds.
> 
> OpenEmbedded is already carrying the same patch, added when updating
> GLib to 2.90.1:
> https://git.openembedded.org/openembedded-core/commit/?id=d3d0a82224afad263897b851a63d7caf3a369d51
> 
> Fixes: 
> https://autobuild.buildroot.org/results/f94ba7938b2ed177234a1bb7f50b0aefb70cfc25/
> Fixes: fabeb8ac213ddbeb182644c8f4324d75b35ddf9a ("package/libglib2: 
> bump to version 2.90.1")
> Cc: Thomas Devoogdt <thomas@devoogdt.com>
> Assisted-by: DeepSeek Flash Latest
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
