Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0601B606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 14:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=chLlwzs1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96A6C606E7;
	Tue,  8 Dec 2026 14:51:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wpt09TOJt-Gz; Tue,  8 Dec 2026 14:51:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF3E2606C6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796741491;
	b=o1rskGx+Du+shgnUEUhGHKzq27xNNDGLFNJMSW97ug/TwSYfWLgsqyDrp0pFho7+CP7W
	 bCsHkLxlOg7VynL8ETgUujzK1RsTzvlus5sOtj7ncFgv/jZMmR7BFNcalgj8C+FslRAxG
	 mLF5h73QirocI8+sxgjUENaZOpHDC/2iA3nHuYa0jMrKx0/lx0hkJ3ONcQnIeLS6bqlQl
	 dcgvWZqNMp2OomkOU8mehsVvSL3kOai70StWHpAVNhtB+ypHZDxsNGNyE9YfGp0IATMmt
	 8kNwfXY1YB3edgyV4jnIhPFX2ns+Z7ed3EhUgsFzo4wxcqvAzCKfnOrzuiNJzCECuNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796741491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=yWFX7xT3p0mDggo4FCAuxcejUBFruV8v5ctyExM6lOY=;
	b=s8o7Rjrc9qP8jWwAcCDIOgcq6ow3iDZuORjmDhZVhf0Ia+Dt//HS4FvqfoXtzJRwXm4Y
	 NmN2fqAogDo+ermJZwNJtSduOOgAZmCdFSvQFmec0CuArp6aeYsk7kxWXIvW7sFfmDHD6
	 cdJKhntCQVd8P4imoxuwyyQB5G47XFUjt/LZMGl8ZFeByzpTwPF4O2nusNn937OUjC4hz
	 LkKsH7HmgjIHaSOA2Q6trST0j6kQ1Prk1I3z9238hyQpFZV/wsIcQ8KtmRaX3Ia4WRJaV
	 7N3qEgq+ujagpiduyR9GqkLpvkhM8MTnP+RAYRXxJamDAPeJDKI8lD9f5RflhOTRvRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796741491;
	bh=yWFX7xT3p0mDggo4FCAuxcejUBFruV8v5ctyExM6lOY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=chLlwzs1keYOiecGDHqZvBUVXNkfTJjbFIwF7hnZKWvLTJZmdJterZJItgCzp8QwW
	 txmNSvlUlApIQFy+TVFXDGPpxsto8LIhOhZnaXMOGmEsCW/c5iA4oUsH7qjt3OZ1Nm
	 KdzMCiUM7wHdlJKwjrFWl/NYuqzx87le3HE5rVitw38xTvjB5DhoYxPLLN7qbmTQGF
	 Dw/SWcbCyo2Hs7K/tmY+nor0VsdC6tBNprdehbLeo0JHMnTgQcNLvwBKcjE2zs1OM9
	 1f6UTGDVSwr9/JlcpbVUs+o22VTIv1o1/7CVpBV2hHJrCVc0SqwGwHBvHf0sMCfrkb
	 vP8TzgaFp0zMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF3E2606C6;
	Tue,  8 Dec 2026 14:51:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DCEF02FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:51:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C2775606C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:51:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eCmvxHpx7TPf for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 14:51:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2137560685
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2137560685
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:51:28 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 765EC2C81F05;
 Tue, 08 Dec 2026 15:51:26 +0100 (CET)
Message-ID: <c010f777-10d9-4e8a-95ca-2b81ea8a9a18@bubu1.eu>
Date: Tue, 8 Dec 2026 15:51:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Titouan Christophe <titouan.christophe@mind.be>
References: <20260713113710.1732927-1-chakrabortyshubham66@gmail.com>
 <20261123183522.26379-1-chakrabortyshubham66@gmail.com>
Content-Language: en-US
In-Reply-To: <20261123183522.26379-1-chakrabortyshubham66@gmail.com>
Subject: Re: [Buildroot] [PATCH v2] package/unrar: bump to version 7.2.7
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/23/26 19:35, Shubham Chakraborty wrote:
> Upstream does not provide a per-release changelog for the unrarsrc
> tarball itself, only for WinRAR. Latest release available at:
>   -https://www.rarlab.com/rar/unrarsrc-7.2.7.tar.gz
>   -https://www.rarlab.com/WhatsNew.txt
> 
> Tested with:
>   - make unrar-dirclean unrar
>   - utils/check-package package/unrar/*
> 
> Signed-off-by: Shubham Chakraborty<chakrabortyshubham66@gmail.com>
> ---
> Changes v1 -> v2:
>    - Drop UNRAR_IGNORE_CVES += CVE-2022-30333 (version 7.2.7 is not affected by
>      this CVE as it only affected <= 6.12).

Applied to master after marking this as a security bump and adding 
details about the fixed security issues.

This was a bit confusing to understand here. This project has two 
versioning schemes, one for the unrar tarballs which we use and one for 
the winrar product, which upstream release notes and the CVE database 
use. So CVE-2022-30333 doesn't affect any stable branch, it just looks 
that way in our cve.py checker as that sees 6.2.12 (the unrar package 
version we have) < 6.12 the fixed winrar product version. *sigh*. 
security.buildroot.org has it correctly though.

Once you understand that, we can look into the WhatsNew.txt and look the 
changelog entries from winrar 7.22 and 7.23 which is what the bump from 
unrar tarball 7.2.6 -> 7.2.7 gives us (*sigh*). There's another CVE 
here, which will have the same version matching problem because it's 
fixed by winrar 7.23 but we have unrar 7.2.7. Not sure how well our 
vulnerability tracking is equipped to deal with that.

Thanks for your contribution,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
