Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892F2606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 00:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gfnZduih
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5DF7A405C2;
	Wed,  9 Dec 2026 00:40:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l5PbEGNpkk4c; Wed,  9 Dec 2026 00:40:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A2524058C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796776810;
	b=MmBgNbBZ/GPszMbgu1rut7ji2zI7ICwR+msLPvzNGprURxrynRjUqTCiXEefRQNUfUQL
	 DFuo7DqQH7VH2a3E7+f8WCUIZ5VH6NooypSJpKvGsWvfR4WSeB/Ru2E2X/osnSeCs6uZF
	 LhtFziWJ9gUsAR2dUT0qKqY3p6i+6LjV4ua4x5gtRkz4DZr7DTDmYpfPEIDsESfW6Eu87
	 Les5KbYkxk2xNqFYrhzWFrgpsNPV/3IW7zs7/FlC5+vXeWVFjKoEuVHfvid9FiWHaGy9N
	 TRP1efZSPaPrybnjlJX+FjoW570BERjfam1YnrY1javTCA7cYHrPuzLNX2E9H0BxPyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796776810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=AwqPBFHWHT8/Mtsw2+RxzdeHfJRJPWAC5ulN40sKLHg=;
	b=dMdiyKxIiSLXjWU2QAi0ByBtqTpaIEECSXuls3wOF2S3RpkObXvm9qIkbCqDLYO9dMcJ
	 38v/04dC6ru3hJI+AXbQOQAWulkulr3uw2hKKb6LVhd7S1DCqUKy3S9VQsaVuWF2anHsm
	 DXRPgednEnZUkJ7vbJrSh3Usv/+Z92OR58nEcPNd3LbjOvBulpB/kF4H6fV6WALtVdqw9
	 Jl+PwzexaYtQ0b0Q8z14xO4+KOgytSoBjy7a/ejwWoiMXaQHVcuxsjVY6ASE/eAkbblWa
	 l5lxd7oUwMJWjuXznaJP9q76n0vVYB58nUbgGHWHPRwIQYbbwgKIpG4v/pmPyfnEqXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796776810;
	bh=AwqPBFHWHT8/Mtsw2+RxzdeHfJRJPWAC5ulN40sKLHg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gfnZduihEPzLq6n8lEK7/M1gIHsH7Bk2VIOnvaXGrTBe4jKikamRkfh7KfWK8DYwV
	 RiefaVa8leFv3cz2MA6ynJJ5ocnDPn11kJPAlgDbN9OX6HjdHiHjWdcXePlSyZYoUr
	 JAWYG3f5MF+8WnCC4ORMnaOS4w6VZmbmkA/mZtmTZZJqA2qxqFKvXXZJ13qNrxfH5U
	 /ImBWD+fjHvOw3KdrM3eRIeikDjcO3cZpJdhhCFpXqKGt0u0gXi1T/1BUWb4lLLHzg
	 7T1pdiQadUDs07PkDyjvjcx+TsL93m4c8QxEvYIQLtkErMP4nNHJwbgOF2Xxvybsb4
	 Mtg2QQ5vEnGUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A2524058C;
	Wed,  9 Dec 2026 00:40:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DB1A2FF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 00:40:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5F7D34058C
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 00:40:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bdEm3Ew-wiGz for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 00:40:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 425464040B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 425464040B
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 00:40:06 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8BFF72C851C8;
 Wed, 09 Dec 2026 01:40:04 +0100 (CET)
Message-ID: <f7201d31-0d5f-4271-a4fa-647172abb35c@bubu1.eu>
Date: Wed, 9 Dec 2026 01:40:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261208222721.3150314-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261208222721.3150314-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 1/1] package/python3: security bump version
 to 3.15.3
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

On 12/8/26 23:27, Bernd Kuhls wrote:
> https://www.python.org/downloads/release/python-3153/
> https://docs.python.org/release/3.15.3/whatsnew/changelog.html
> 
> Rebased patch set.
> 
> Fixes the following security problems:
> 
> gh-162577: Update zstd to v1.6.0 in Android, iOS, and Windows builds to address CVE 2026-124851.
> gh-162493: Update bundled libexpat to version 2.11.0 for the fixes to CVE 2026-124317, CVE 2026-128241, and CVE 2026-134703.
> CVE 2026-16052, gh-161707: http.cookies now raises CookieError on any attempt to set a value string that contains the reserved separator character ; to any attribute except comment.
> CVE 2026-115791, gh-161705: Remove sys.path[0] in gzip, tarfile and zipfile command line interface to prevent shadowing standard library modules from extracted files. Issue reported by Jelle Zijlstra, patch by Gregory P. Smith and Victor Stinner.
> CVE 2026-124249, gh-161569: Fix http.cookiejar.CookieJar deleting a stored cookie when a response from an unrelated host sets an already expired cookie with a Domain or Path attribute pointing at that cookie. The cookie policy is now consulted before an expired cookie is allowed to delete an existing one.
> gh-161192: Update bundled libexpat to version 2.10.0 for the fixes to CVE 2026-113351, CVE 2026-115506, CVE 2026-117610 and CVE 2026-118370.
> CVE 2026-116566, gh-160898: socket.getaddrinfo() now rejects null bytes within host and port parameters as this previously caused the values to be silently truncated.
> CVE 2026-115559, gh-160369: imaplib.IMAP4.starttls() now rejects unexpected plaintext buffered after the STARTTLS response, preventing it from being processed as TLS-protected data.
> gh-160499: Fix unbounded memory growth in asyncio TLS connections when a peer stops reading but keeps sending records that make OpenSSL generate its own replies (such as TLS 1.2 renegotiation alerts). Reading from the peer is now paused when this output accumulates, instead of only when application data does.
> gh-160506: Fix os.path.realpath() on Windows returning the wrong path for a broken relative symbolic link reached through a symbolic link to a directory. This allowed tarfile extraction with the 'data' or 'tar' filter to create a file outside the destination directory.
> gh-161323: On Windows, the 'tar' and 'data' tarfile extraction filters now refuse member names and link targets that have a drive but are not absolute, such as C:foo, with AbsolutePathError or AbsoluteLinkError. Such members could be extracted outside the destination directory. Fixes CVE 2026-107784.
> gh-160420: Fix zoneinfo.ZoneInfo on Windows accepting keys in which a component after a / starts with a drive letter, such as America/C:\file. Such a key could open a file outside the tzdata package; it now raises ValueError.
> gh-158907: ProxyBasicAuthHandler and ProxyDigestAuthHandler no longer send credentials in response to 407 from a direct origin. A scheme-less lookup against the origin host could match passwords stored for an HTTPS URL and retry the cleartext request with Proxy-Authorization.
> gh-158928: Fix a buffer overflow when initializing a bytearray from an iterator.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
Applied to master, thanks! (I've reflowed the commit message)
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
