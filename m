Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180A8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 20:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S4WHAfhz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C233E606EF;
	Sat, 12 Dec 2026 20:07:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gTPz-EQgW4kO; Sat, 12 Dec 2026 20:07:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DC97B6062A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797106074;
	b=WL7f235V9kOeV6CBfWUDRfSe8xXUj010qRUa8Psk9ghhkEu0NxueWCSSvWcI7pI7/Htn
	 X831/hWMwYFUcvWg0dG1mzTlaTtyReYtI62jkNyS7UCj9NpqUy/m/qdzhT4BwLkMF3s1i
	 dhQEmhk3UyJb55GGFekaANB/xm/vn8LYyeqr5t26JBCs9CYFZeeKAoYJrqzwsFnlChSCC
	 UDxD2aghyDrPMl74Q9bB1QQe5jzFfb82HaupBefTXlnVkHur9F+twouec0xP6zzBOSXE3
	 /lfA/jnagPYni9UAv7V3fEqLXe8pEOUQh8Uj0YUJOBcJqgCWFQE3QP1VfuuqVZIjUgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797106074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=qrRe5WAI+qocq0KTmUqftr4JvAM3vFTB+SnmhIygeSg=;
	b=Pue7E6X8RflCYC6VZqOPFjZIAJ4n7/qKs6GGpfD9x1AzYKu/5i+jhefsLYER+p17TkcW
	 JM7S2rPLscP12MHUM53fzOFqzZAOnDBlItz/j+BH0GyKWOGWT4dyGl1x0Kr8g6mHR/R9N
	 kz2ihvJbMb/weMa0+8vSyvvdlPaVyUwiT/C5YkBN4vtLtq3XPUBkI1arnY4ReBzTeoaKY
	 ql23PH9M1oSFJ+Qx3CxFftjhu2dYemn22OwAGc/gBY1h5SQD9Av7GvcOu2Uq/A+lNd8Bs
	 Q24N0JkemVfbp3Ueg59/RPg6lC92PAhJjVoLO3S5Hgyd1Ll4cTPbyvhArrCbf8ZZMcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797106073;
	bh=qrRe5WAI+qocq0KTmUqftr4JvAM3vFTB+SnmhIygeSg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=S4WHAfhz6jOE7Hqxzuq9LPI+eHzrmP/YoQyDjh/YkbZgEMC264tfl+wuMWt71AuWp
	 WJRVkknir2TgJnBZtVMIXFVyR1Jt3evqCiiorKxN0KGozM3U+Dix963OJwOacpzfkb
	 iJ0mv2bo2ybKJ7hERhIviVdLOzOtH0SJwBloZl44UHK8JvJLO8301TT5uaxaADO5ae
	 2GpeO2Ddh6dRw5+MFufuwndqjT0R7q1uG0mPgEfZYZYEP9vZaVHW5q5+kU8KVpPZzf
	 mIRzB8T3ABioOhKmIdv5hFvbWELRnev37MIX4s3NJ5dEDbnctgZWCCDOSoTfEflf9x
	 18q3Ig3Mp8rpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC97B6062A;
	Sat, 12 Dec 2026 20:07:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 366F7778
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:07:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3429580F20
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:07:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BPuM4GbBSZ-5 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 20:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 02A3580F1C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 02A3580F1C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:07:51 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 715942C822F9;
 Sat, 12 Dec 2026 21:07:49 +0100 (CET)
Message-ID: <af0fe6ec-e1bd-47cb-a75e-df9c55a3e9c4@bubu1.eu>
Date: Sat, 12 Dec 2026 21:07:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20260204192854.1471862-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20260204192854.1471862-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 1/1] package/ne10: fix cmake 4 compatibility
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2/4/26 20:28, Bernd Kuhls wrote:
> Fixes:
> https://autobuild.buildroot.net/results/ec7/ec735e666c11972a766422d592e044afe8829a57/
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
