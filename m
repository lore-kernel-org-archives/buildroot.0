Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EA9606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 20:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JVlw2oiD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F1D98223C;
	Wed,  9 Dec 2026 20:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5TJ_LfakvsYn; Wed,  9 Dec 2026 20:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6ACE682231
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849837;
	b=s2qyifXhHidB9/IE9dheoWdagCgj2A8aD5kdfSdnNsWqX/lM2mUMXvc01MGz4wOktL3U
	 SHy6ttJGn4M83jwvEcURFZnlxzOwFlEn5Jm4HcHY2V1DBKqsUSPbohTuwLI2cgBEb+obn
	 K10ORdHzStK69EG0POfJw3f/clOBXcX0a8JAcow/6OKN5y8iV8TiglyPEctudPMFiXMlv
	 J69/3bolpzgTR43oGdOl3HSQsLHvhQiCjBSE2ZyQgM5+8K8VbRAJ036zw55LCe2m307OX
	 w2huJT6Pn4fqvWerfH25Fw4PG2kycm/D8whzDqhUANdLAFUKpJt4CX74T5MW5yGVjfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849837;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Plbs2pUucAe8soA2uYfgr+WPEU9+3oH7jw0uLt2ZdQo=;
	b=SntsA6n7/2Uj0X9AoNd6ZNE/XbCoAZChtP/HDNaUNCU0Wa9BDBTe/bu3BNkIqmK5OAq8
	 tT09BtC9AxpjfZTIBG4VNUMEie78UtubNDISTv8adKoAeRnjIoxIqdgXwbaGzXbfwTNkb
	 huKzrLD4ybm2o0XWVs8iyz3NKflXoIOSOOmQD9ZVhuGcNuUpFqZqXMDdXxzeDAKWkivGy
	 jLk1BYXRVtYNTUO3dleye7HZiLVUwQr98cIpy8/fG2uvtfidwDAnNTZcrdbJr8qutUdzs
	 +2yI664rrXhCm4Obetzy+al7+xa9zIJxO/pD8omXzEibPT/hwnNnsESbkP+V+2Gj5ag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796849837;
	bh=Plbs2pUucAe8soA2uYfgr+WPEU9+3oH7jw0uLt2ZdQo=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JVlw2oiDnRtExsrFZoKdKv386qVez10gzIrUjwaSMumN5VsyR+mGnKlTzxO8oNTx8
	 CO/z/xkvATptGfXyaXsSGw3kwK9Bg1q9YBJy/n4E6RLTo2ZI7ipncHZuZdimKOAGAp
	 HzrsPIXmNgSvoUjFDEi+8JAJK0ztpB1T7dVOmLgx1moE3ubmjamHgYVfmWMBOEoFTl
	 ejKRzUGah7kC9bfwTdeCGltwtr9WhaSe/D9Lz980hDuvExRdSVfgUqGbDSiSiWe/oD
	 QfbliNx1MPZzQZU2wuaEBGPi2RZz2vZLCSFdszpiZGQOcr0toPYG7+/lMYHjZ0kmDp
	 3QR/tOwr2hLvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6ACE682231;
	Wed,  9 Dec 2026 20:57:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D3BCE372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:57:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D10DC400E9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VDZ6KgzIgnfm for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 20:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 054E6400C8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 054E6400C8
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:57:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 4BD0419F5B2;
 Wed,  9 Dec 2026 21:57:09 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 09 Dec 2026 21:57:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:57:09 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261209090944.8524-1-yegorslists@googlemail.com>
References: <20261209090944.8524-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <5e5efdea345955dd28b28bfb3059d25e@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/libcurl: security bump to version
 8.24.0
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

On 09/12/2026 10:09, Yegor Yefremov wrote:
> Fixes the following vulnerabilities:
> 
> - CVE-2026-111480: pause UAF from within callback
>   https://curl.se/docs/CVE-2026-111480.html
> 
> - CVE-2026-111481: server-set cookie still aborts cookie jar load
>   https://curl.se/docs/CVE-2026-111481.html
> 
> - CVE-2026-111482: libssh2 known hosts prefix match
>   https://curl.se/docs/CVE-2026-111482.html
> 
> - CVE-2026-111483: GnuTLS accepts non-successful OCSP staples
>   https://curl.se/docs/CVE-2026-111483.html
> 
> - CVE-2026-111878: OpenSSL provider UAF on TLS shutdown
>   https://curl.se/docs/CVE-2026-111878.html
> 
> - CVE-2026-111950: TLS session cache diff scheme reuse
>   https://curl.se/docs/CVE-2026-111950.html
> 
> - CVE-2026-111951: curl -OJ truncate without filename
>   https://curl.se/docs/CVE-2026-111951.html
> 
> - CVE-2026-111952: OpenSSL provider use-after-free again
>   https://curl.se/docs/CVE-2026-111952.html
> 
> - CVE-2026-111954: upload reader failed redirect UAF
>   https://curl.se/docs/CVE-2026-111954.html
> 
> - CVE-2026-115528: wolfSSL TLS connect without cert
>   https://curl.se/docs/CVE-2026-115528.html
> 
> - CVE-2026-124333: pinning bypass with TLS early data
>   https://curl.se/docs/CVE-2026-124333.html
> 
> - CVE-2026-124334: SCP upload failure ignored
>   https://curl.se/docs/CVE-2026-124334.html
> 
> - CVE-2026-125700: borrowed header list duphandle UAF
>   https://curl.se/docs/CVE-2026-125700.html
> 
> - CVE-2026-125701: HTTP/2 proxy CONNECT leaks auth to HTTP/3 origin
>   https://curl.se/docs/CVE-2026-125701.html
> 
> The remaining five issues fixed in this release only affect Schannel
> (Windows) and SecTrust (Apple) builds.
> 
> https://curl.se/ch/8.24.0.html
> 
> Drop patch 0001, which is part of this release, and with it
> LIBCURL_AUTORECONF.
> 
> NTLM support has been removed, so drop the now unknown --disable-ntlm
> option.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
