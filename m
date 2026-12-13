Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF5F606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 15:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e8+K0ePJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33EBA80D93;
	Sun, 13 Dec 2026 15:48:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7dD7AU2v8lX; Sun, 13 Dec 2026 15:48:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4E3C380D81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797176935;
	b=MIZUAGmqopLANZODt3OHl+RsmHC1GCJszIIbgApS4brefIfeqtZLVlPVYdZUJnbbkPXb
	 hGcyVzVk9hCpsvu0qliU1c6mr7MhZPQxIMYNlFFo/3TYP+pid4aF/5o3sIxBIcDCKFkOL
	 ++9pO0FRPgc9jIIj7mg5e2rqTz6Yjjv4wRLMGKMjZ6D0e9VKzO6u/6cOxSKLPDBKEd7Bj
	 URIgZli6aWhDm6j57rtZpzGpHDdsxyWSRUa7zby59Q/7ogQr9uFbCbJwdGQsJg5Knzgsu
	 RZ9kWnRg4kX6hUZmmlBe6PC5fxH78TkfTJFaOF4muf9jZ7QFNpLDWOsS9BqLyLtew6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797176935;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=NaRPRqJikYCLT6SnOr+ffOacQHXIHKLBlryMiWVRcMo=;
	b=de9O2ql74mTfSjBYqwY14krMxqOHQPhFCdnPRQjge/epG8iqHVBB/2wEjQMpIu5VpxED
	 TbUsGsqRXxkKQkZcnjqe+2z3+gpkPtQfkHOt/CR4KJN2ju2HaZiwaOUx1Z/laEmASdu+H
	 D00av54VIPzzTXda0QT0UyhlLCjmONsP/1EUuXS65QQ9JudRuI3Yv5b7Om3G5CczKbgSs
	 cgAFjRXSlTCV18PuXDri5MJux3m+x5wfdbRV9Qp6S/GZv9I1ixaH26rIl3szv2//Pd6VK
	 tMTclVLpSsDNGvZPpzajbn5xb2aqqKQmbkItW9+wGiP60I4fz5dj3HGTNMmFRIGR3pg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797176935;
	bh=NaRPRqJikYCLT6SnOr+ffOacQHXIHKLBlryMiWVRcMo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=e8+K0ePJ43RQhcXvkvp567RS4o5TBk4TTn/BcUJdMIk1cwQ84YGLZXBWbLtBwSm/q
	 eun5l3qTVkVvEioK/Ev4CKvCMJQDK7OavJ7m78J9NG2NnMzLxrLyowQmnqx77+51bf
	 ho3LYVSdL6v5BhxELjHid/DCYHItaE8j+GCzHi4CaCfUmYH3lKrJ7AeAwccol/aUCz
	 /bgHfMEWAHySeTYVFXAgcFRDTk6THeovbqA0ZlmbwLKvO954EFfd+QiRioDhwXRNEG
	 vniZ2qQmhIT4+UyNkRLB1MzdAUPkBwxxiBq1fBgYR+ChPJPGrSXiEfs8qCFxWcBPMU
	 v1pb/7INUfBWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E3C380D81;
	Sun, 13 Dec 2026 15:48:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 10D18762
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 15:48:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0361E60618
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 15:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2LNy4x5TfTQb for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 15:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70B7B605DA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 70B7B605DA
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 15:48:51 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A89BF2C84DB4;
 Sun, 13 Dec 2026 16:48:49 +0100 (CET)
Message-ID: <8d056753-a5eb-44e6-92fc-36094012456d@bubu1.eu>
Date: Sun, 13 Dec 2026 16:48:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>
References: <20260525200107.639014-1-chakrabortyshubham66@gmail.com>
 <999b5fe4-f0ea-49a0-9df4-17be5ff9ee3b@bubu1.eu>
Content-Language: en-US
In-Reply-To: <999b5fe4-f0ea-49a0-9df4-17be5ff9ee3b@bubu1.eu>
Subject: Re: [Buildroot] [PATCH] package/tk: bump to version 9.0.3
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

On 12/13/26 15:02, Marcus Hoffmann via buildroot wrote:
> Hi Shubham,
> 
> On 5/25/26 22:01, Shubham Chakraborty wrote:
>> - 64-bit Capacity: Data values larger than 2Gb
>> - Unicode and Encodings: full codepoint range, added encodings, 
>> encoding profiles to govern I/O, and more.
>>
>> For detailed changes, see the upstream changelog:
>> - https://www.tcl-lang.org/software/tcltk/9.0.html
>>
>> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
>> ---
> Tk 9.0 needs to be bumped together with tcl 9.0, so this needs to be 
> sent in the same series.
> 
> I'll have some more remarks on the tcl series as well, so I'll mark this 
> as changes requested and you can resend this as a single series.

Actually, I've applied this now together with the tcl/tcllib series.

Thanks for your contribution~
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
