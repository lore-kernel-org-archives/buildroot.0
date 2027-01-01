Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C27E606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 12:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=olBLzXkc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2E0C80BD2;
	Fri,  1 Jan 2027 12:35:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V4sOjie2S1Fe; Fri,  1 Jan 2027 12:35:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0B82380BD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798806907;
	b=SDz5PtogcUHCG7xmaa7ISf9jSW4JKzhKwBcKA5BFPVbcR3aSQPWL7n7fv72g3Eq4lplJ
	 J/l8ZwCun6DEgliGz0rnaRRZ+u0eSdhZt3qk692RefA57uGB8RO5ERWIcwV68YwHzpuZB
	 3O7AolfqBd3f7KHOJqFt3YC53xi7Bc5V47Ap2re5vBxfIujFfVf7u2zkaRC4XRWymoC7l
	 8OEyWlEN6wzfvxI8hX7rV42XItxSZ+nmG5ni/B9ivuiKDqsFW0K5Ox0wsygnAC4wXeG72
	 2TvKW6+28vjMBGgSTuThGoc7bd7rK/iarTGo8Fnxbhl1nFFX9708Yi9/vXKSOdmy+3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798806907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=w5DngE8wB4wVFbgbYiXaU7tZML4PdN5glioH/oiYKvw=;
	b=TMtbJ9GUHwf/GDwYidfEKrFS6ss8MPg8G4LtNjSEJyhFQbMR6H8aiSCS1+qr1K1jNkhm
	 K8uvpCGJbCheTdbnGWmcR6MG9lj886dPH+0I5rnNP7BWzuypBw1ocXXEkn0kL6Mww08y2
	 oK5M7HaSv+7qzOAxqguQURRAjx12MmdVzkXg3+z64IEjkd32AyVIsACJ72EVFHpIIVYjw
	 PUCHjUTuscM2gq5O3HYdJzKC8DQeywwwiFYu94voGZVdQ2uVxBy7Qbl7K3yPq4RpPhIc+
	 lZEYT3dRd9Dz6kvJAA+e6WPMpfnuoRQ2yYCFCZ96zF0wPy7sU1TcVs5n34CJYrdtbYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798806907;
	bh=w5DngE8wB4wVFbgbYiXaU7tZML4PdN5glioH/oiYKvw=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=olBLzXkcYoiGW/KdiTXw4p1TYTXAGoRpMyv38rKh3UA/ZVrcY97xnWa8rbxprqrgx
	 rik1QPBlD4V87sLFNMxJ5lMk5bvhkfpITHA/JSvw0OLUbvXyfvsJPvEYJKRy4b79E8
	 AwEjK9D+ilgnPyz/DD3V7jmki5hTMSpnfhTU++Dqbka5XBHcd4p/9A/wHMyPeysgtZ
	 dvHRIljJV10tIbH1LKLf7XTF0C/Eo+hADlCXryLUoEHu49hP6Tod5dd5yuGHJaevY6
	 HEa71IH49lxUb3CoHbOnkldhJeUb4UnpTtlYXTaMemjNJ5deVdVMf02Zbxd07yhQZA
	 CPAgJm932wo/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B82380BD6;
	Fri,  1 Jan 2027 12:35:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D588A106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:35:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C792C60882
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:35:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wGHwOruE-PUe for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 12:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9EF4E606A7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9EF4E606A7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 12:35:04 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 5C1302003CA;
 Fri,  1 Jan 2027 13:35:01 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 13:35:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 13:35:01 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20270101114303.1060393-1-thomas.petazzoni@bootlin.com>
References: <20270101114303.1060393-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d523df09406909c2e36ed7df46aa6c61@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/uboot-tools: force -O1 when
 BR2_OPTIMIZE_0 is enabled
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

On 01/01/2027 12:43, Thomas Petazzoni via buildroot wrote:
> When BR2_OPTIMIZE_0 is enabled, the target uboot-tools package fails
> at link time with errors such as:
> 
>   image-host.c:(.text+0x80e): undefined reference to 
> `image_get_checksum_algo'
>   image-host.c:(.text+0x102d): undefined reference to 
> `image_get_cipher_algo'
>   image-fit.c:(.text+0x1c72): undefined reference to 
> `fit_image_decrypt_data'
>   hash.c:(.text+0x379): undefined reference to `sm3_init'
> 
> The problem is that under certain configurations (like
> CONFIG_FIT_CIPHER/CONFIG_TOOLS_LIBCRYPTO disabled), some static U-Boot
> functions, like fit_image_setup_cipher() are compiled in, even though
> they call functions like image_get_cipher_algo() that are not compiled
> in, hence the undefined reference issue.
> 
> But fit_image_setup_cipher() is called in a code path that cannot be
> reached if CONFIG_FIT_CIPHER/CONFIG_TOOLS_LIBCRYPTO is
> disabled. U-Boot relies on the compiler removing unused static
> functions at -O1+ to drop them; at -O0 GCC keeps them, so their
> references to unlinked symbols remain and the link fails.
> 
> We've tried fixing this in U-Boot directly, and requires some fairly
> invasive changes, and we are quite convinced that they would be
> rejected by U-Boot upstream, with the argument that we shouldn't be
> overriding the default optimization level used by U-Boot build system.
> 
> Therefore, we force -O1 for uboot-tools when BR2_OPTIMIZE_0 is
> selected, so that GCC eliminates these unused static functions.
> 
> Fixes: 
> https://autobuild.buildroot.org/results/1c49987aa795e11e4039f55c9366befc277da313/
> Fixes: 
> https://autobuild.buildroot.org/results/fa2545c1f15fcb401c067061e0a6d43cb0d3448d/
> Fixes: 
> https://autobuild.buildroot.org/results/c3e4cb442c4ecca672953a406034f8f00696a098/
> Fixes: 
> https://autobuild.buildroot.org/results/de1c8f850eb904e02918affdfe2a0db511955966/
> Fixes: 
> https://autobuild.buildroot.org/results/88955b6b679059e5930ae3782f639048898fb70a/
> Fixes: 
> https://autobuild.buildroot.org/results/29bd5fbb83a4a2b2857fba9297a4809193b4b349/
> Fixes: 14a0169714cd5c35be40faadc066412f144bc1a6 ("package/uboot-tools: 
> Bump to version 2025.10")
> Assisted-by: DeepSeek Flash Latest
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
