Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B50606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TZ29aYeC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98036606CF;
	Tue, 29 Dec 2026 11:21:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-pGo4B-yTT2; Tue, 29 Dec 2026 11:21:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B0441606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798543274;
	b=LSyk7l0gcQKEXYgXuulTZrXLTqDJ0o4UBkQvEvrll1O+R3wLCu9WPoIGxQX5IyW8XQ3I
	 lNVo9StpnxbNeGCy3kEDllmIKPwx3J/MeNKsH9pIUS0adiZD3XFuO0DhMCdEJqW2WU227
	 SrT+KENWD0rBgn8yFq/bi63GHvWlLdP0JXqAl3QrwbVKLmrdvnQVcL0CrX012dQytsUf2
	 eZafnR7Gq2oGYW6/IZ09OsxrOAtW1ggnfcW6HwdOEY8gKIJDEF8h3VnuBdl4mZDHDedgH
	 MvK/jBNtxZVYesdwyrAZy/F9Ut/y5b5iIPjQ96r2YzSBbn97YGK0fbLnQw5SHiazKXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798543274;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=vtDm50ptcTSVjuUL+HLKGGfwsZGfidnTTvi/K0Kd+ik=;
	b=nZuazV6OShDqWIH69tIa75i13CtVFFju0oCCeVACC5HSEzkHzKkuCoumiTST3g00r6vI
	 3XLZt8Kn5xughju1QWgfxUWCTs60aj4i/knubroalmNdmIQVek3FnxpAOynRAib7E8j+n
	 gbDd2WzgUtcd3f5EuYzwe7XNcPXy2uLOcfP02hWK7LpNxqmHhel4ieCXBG+OGmzQhYGkX
	 ruJMXqFbBGUZhIVM5RRnmoCP+T8gpYM6gE3PRgL3w9Nb3FayqrSmPJw2+YrVslurc3Prg
	 A7Y2DBCzhhoF0efgScDXTcrQ9UvUDICEDCX8FYM19nwsJoJ6dvrRZ7PIpe9pUb8BdUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798543274;
	bh=vtDm50ptcTSVjuUL+HLKGGfwsZGfidnTTvi/K0Kd+ik=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TZ29aYeC3Q+QMAciCiF3cUzCR/Ej3et3mQhc4lUHo6gHqWqYvmL/sRjZq8aLwS3lx
	 lbwQI6c13jmb2y/07xmBVW61g7lGX7Knnva32hn6BSaDtNawDs00sZa8wMpv9tUxC2
	 lPu0S+FHDA0Mn5h5IVJE/cBwqBqYsf5uPDN03QnKumJ9MI5LACyl6hQnJGw4HbSPjP
	 /wIsSHNOKhBbMk4CIqQHATs9OIP5kAexUurZZNG4TUzIxPZeYUOXmusnLjvm7ZkJJQ
	 7arZFdeexTaBPb5zGOfdfjnjeLFWj7MBIhY1kuJoVIiuN9nHGNdal1eay5GW1HguFI
	 Q1OCmKT6QqRjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0441606C2;
	Tue, 29 Dec 2026 11:21:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DC50A0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:21:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 73ED980879
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:21:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J7TIYSHro6sH for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:21:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9E89A80865
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9E89A80865
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:21:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 78B1743BA4;
 Tue, 29 Dec 2026 11:21:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A68A1F000D9;
 Tue, 29 Dec 2026 11:21:09 +0000 (UTC)
Message-ID: <e6d01267-9b39-4158-b2e2-af4ded4b614f@kernel.org>
Date: Tue, 29 Dec 2026 13:21:03 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org,
 angelo.compagnucci@gmail.com, thomas.petazzoni@bootlin.com
Cc: Sergey Matyukevich <geomatsi@gmail.com>
References: <20261103-b4-wpa-supp-driver-v1-1-3a9ba4cfc5ea@kernel.org>
 <23a1fd3c-f176-46e3-a6f7-1e10ccffaa41@kernel.org>
 <1ed7390c-9d6c-4d3f-ae90-e84dbbbb709e@kernel.org>
 <d623f68b-0896-43b9-8b89-97aff34fc8c3@bubu1.eu>
Content-Language: en-US
In-Reply-To: <d623f68b-0896-43b9-8b89-97aff34fc8c3@bubu1.eu>
Subject: Re: [Buildroot] [PATCH] package/wpa_supplicant: add wpa-driver
 support in ifupdown.sh
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Eugen Hristev via buildroot <buildroot@buildroot.org>
Reply-To: Eugen Hristev <ehristev@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 13:17, Marcus Hoffmann via buildroot wrote:
> Hi Eugen,
> 
> On 12/29/26 12:08, Eugen Hristev wrote:
>> On 12/17/26 17:54, Eugen Hristev wrote:
>>> On 11/3/26 22:14, Eugen Hristev wrote:
>>>> For configuration files like :
> 
> [...]
> 
>>> Hi,
>>>
>>> Anything missing for this to be merged ?
>>>
>>> Thanks
>>
>> Maybe I missed to CC the proper maintainers, sorry.
> 
> No, it's fine. Your patch is correctly tracked in patchwork:
> https://patchwork.buildroot.org/project/buildroot/patch/20261103-b4-wpa-supp-driver-v1-1-3a9ba4cfc5ea@kernel.org/
> 
> The problem is: so are currently 796 other pending patches. (But we are 
> down from almost 1100 a week ago.)
> 
> I'm afraid there's not much you can do besides being patient.

Well, thank you for taking care of all these! BTW. If I can help in any
way with patches, let me know. Maybe just reviewing if that makes any
difference.


> 
>>
>> Eugen
> 
> Best,
> Marcus
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
