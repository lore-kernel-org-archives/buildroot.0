Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6E6606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 16:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z8n0WrlU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E314081258;
	Sat,  5 Dec 2026 16:22:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AG3viIgw644k; Sat,  5 Dec 2026 16:22:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E6EA88125D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796487766;
	b=VGVd5qJkomtXBcaLD+r6+JIiIbMlsZs+EveIe/k79Pr1cmtcQXBe1s7eryWPQBu0BJgJ
	 ucDzp30Awzw0hlSxiw62FpU1v+30xaHO+msvRqrtJQYoqoYriwj+9XJ1sQZJ0T/KjKerl
	 QC6qPIfBlytw8ZlfMRAYfohhdkMGnyo4jf3BNpGSyZCYuZs+7nz+ncFr1UGN4p8xdDqmF
	 c52ToiWMQ+WLr+TjNNgM0wxCRWyfs0FTAtGsZiQpLY+a6jsoKbYcpR9TjDoSEp2WVUORA
	 h6IOz530A7D2R0S8Q37JsD1m3dD7IlMD0eaoBqjnqiULin+322uRLsOSiNJfWK/PCYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796487766;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=qG3N3RiErwZDKbNrjPNUECdWlgoLhg/RZGVGmel+yRo=;
	b=sHk3UnMh4+zdyKiBi4B5SC+cPX9A4s86vHiZbYDgxLtzxs9eGsLh60ygVNiosXe6nuAN
	 S37uKUOfkoJ7AqNhbvcnpc3NLTd0G+VVk95XBf0N5I7WCRlzmjNl9w8Mifpz6CF88SGXY
	 THiRDhfcfQQAC9kbmXTaXr2VHsktDb7nx5p82YeWKWbvSjzkleEjbj9GqS955bKi3mHQM
	 o32rveXY/+hxJqjz2Gh3n15seO7hfXiBCJgvlZ35xyly6H9ZRa3vLRTIuosCQkgwHTAyJ
	 tM/ON2CqZczVliS4kcChe0p9HiggRJhsauN9sxU2CJvzzpOynVldjUBJ+Y/xe0AjaAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796487766;
	bh=qG3N3RiErwZDKbNrjPNUECdWlgoLhg/RZGVGmel+yRo=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Z8n0WrlUQyt5RmPxyhu+sG/J+0BRQqj0OosZo16e1hZKvPAMV/dIX1RLsc2rvx4oM
	 EElE7G8FY07i8TUSpY5X8euySw8CfhCm+D8p/sQIMMgnV0IHoWr2i4hNuKvDR00TAP
	 2lBEgfoxFSYGpTTg1VbvSAfcqVwkRaXE1w3kC0SvcpFDjh0IX+7gXOUFLI77aKvk9M
	 HLkkjKHiwzWKOTXrfbKdeSYXu/OAjb0s7RaqAL0sx5clUNQhcXqODKQj0YEzhCLozS
	 GjriWPsT03MTwGe2JI5xKNPBhrcQk3+crswiRahugR5HWAMOz2IqzOPTPmOm58KbtE
	 qwN3YQSwydLHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E6EA88125D;
	Sat,  5 Dec 2026 16:22:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1395D158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:22:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ECE0F40667
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:22:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lDmmqU8lN8pz for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 16:22:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D66E740642
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D66E740642
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:22:43 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 954C9B0051B;
 Sat,  5 Dec 2026 17:22:39 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 17:22:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:22:39 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>
In-Reply-To: <20261205091719.26486-1-bernd@kuhls.net>
References: <20261205091719.26486-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <c41a6ff3bce3c750803b126798e5ef55@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/libopenh264: switch to meson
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

On 05/12/2026 10:17, Bernd Kuhls wrote:
> Meson support is available since version 1.8.0, added in 2018:
> https://github.com/cisco/openh264/commit/bb896dbb268b32c060480d25722c5f0c3f08e9ba
> 
> Added patch to add mips arch to meson build system, in contrast to the
> previously used build system the meson files lacked mips support.
> 
> Meson needs host-nasm also for i386:
> https://github.com/cisco/openh264/blob/v2.7.0/meson.build#L151
> 
> Fixes build error:
> 
> /builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
>  codec/encoder/core/x86/coeff.o:
>  warning: relocation in read-only section `.text'
> /builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
>  read-only segment has dynamic relocations
> collect2: error: ld returned 1 exit status
> 
> For details see:
> https://bugzilla.redhat.com/show_bug.cgi?id=2428281
> 
> Fixes:
> https://autobuild.buildroot.net/results/7c2/7c2232664031cfc441b8615f36bc0ebe3be9c29f/
> 
> The oldest build error of this kind dates back to 2024:
> https://autobuild.buildroot.net/results/e9d/e9df2fe3d7f044c539a775bf41a02e96e01a1d8d/
> so a backport to LTS branches should be considered.
> 
> The switch to meson also fixes a build error detected by the Gitlab
> pipelines for target
> bootlin-aarch64-glibc-old/build/libopenh264-2.6.0/.stamp_built:
> 
> /builds/bkuhls/buildroot/br-test-pkg/bootlin-aarch64-glibc-old/host/bin/aarch64-linux-g++
>  -o h264dec codec/console/dec/src/d3d9_utils.o 
> codec/console/dec/src/h264dec.o
>  -L. -ldecoder -lcommon -lconsole_common
> 
> ./libdecoder.a(wels_decoder_thread.o): In function `SemWait':
> wels_decoder_thread.cpp:(.text+0x3f0): undefined reference to 
> `sem_timedwait'
> wels_decoder_thread.cpp:(.text+0x454): undefined reference to 
> `sem_wait'
> ./libdecoder.a(wels_decoder_thread.o): In function `SemRelease':
> wels_decoder_thread.cpp:(.text+0x4b0): undefined reference to 
> `sem_post'
> ./libcommon.a(WelsThreadLib.o): In function `WelsThreadCreate':
> WelsThreadLib.cpp:(.text+0xd0): undefined reference to `pthread_create'
> ./libcommon.a(WelsThreadLib.o): In function `WelsThreadJoin':
> WelsThreadLib.cpp:(.text+0xf4): undefined reference to `pthread_join'
> ./libcommon.a(WelsThreadLib.o): In function `WelsEventOpen':
> WelsThreadLib.cpp:(.text+0x12c): undefined reference to `sem_init'
> ./libcommon.a(WelsThreadLib.o): In function `WelsEventClose':
> WelsThreadLib.cpp:(.text+0x194): undefined reference to `sem_destroy'
> ./libcommon.a(WelsThreadLib.o): In function `WelsEventSignal':
> WelsThreadLib.cpp:(.text+0x1e4): undefined reference to `sem_post'
> ./libcommon.a(WelsThreadLib.o): In function `WelsEventWait':
> WelsThreadLib.cpp:(.text+0x1f4): undefined reference to `sem_wait'
> ./libcommon.a(WelsThreadLib.o): In function `WelsEventWaitWithTimeOut':
> WelsThreadLib.cpp:(.text+0x228): undefined reference to `sem_wait'
> WelsThreadLib.cpp:(.text+0x2b0): undefined reference to `sem_timedwait'
> ./libcommon.a(WelsThreadLib.o): In function 
> `WelsMultipleEventsWaitSingleBlocking':
> WelsThreadLib.cpp:(.text+0x2f4): undefined reference to `sem_wait'
> WelsThreadLib.cpp:(.text+0x334): undefined reference to `sem_trywait'
> collect2: error: ld returned 1 exit status
> 
> caused by not linking against libpthread.
> In glibc versions < 2.34 this was necessary:
> https://sourceware.org/git/?p=glibc.git;a=blob;f=NEWS;h=da4b2223e946368018dfb5ad73532ebf7dd84181;hb=HEAD#l1048
> 
> Meson takes care of this dependency.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
