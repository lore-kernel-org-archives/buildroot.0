Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A971E606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P59YxD52
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01C99606DC;
	Tue, 29 Dec 2026 11:17:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bguCT8EcrKog; Tue, 29 Dec 2026 11:17:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 16A3F606B0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798543059;
	b=V6ZlvaK8N7WIUBa93GuFXiuMLd7+83tpMxClr6rSvbI7/T5H7PAs70W2Ab3GN+rzGmOC
	 DLoQivDsbpNbzvuyizGOoqe0R9L6e2+195+Rg/al9G8KxBfij4h01Ox/qcL+r+E9OnWuS
	 dyrNdcaXZEod8uteuzj93V3NWu0FiKXR8eqrLsk8iSGvaoZtDQGVNEMs478mDFFwVVVs5
	 n16Xw7P+hsu5U5UxKG3VLHSuhIp7Io060h3lv0POelypPGvlSBaLmfFL6MnaQbFojhVca
	 wxgd/E26qqqeiboj531LlNyWqv1Bpg/P8n8nRVkPj5ROIpyThikWBga1OrOYlMXtbLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798543059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Transfer-Encoding:
	 Content-Type:Errors-To:Sender;
	bh=5+8nNdg0VEVvA9UOYvenWqz7Cm9/CzYe8IyuvLoOzUs=;
	b=lo9v+lhRGhTM+Jng9OY06qk9zCtjHsWUqRgRnZKrnyzEon+S8aEPWNtv3uimqg6V6g1U
	 3vtmvfnNgOnWRriYyQJKC+EXwYV1LgKxeq+Bvnqde9XaEwxn2/pfQmpA49a5Mb5ZCS8mW
	 zzxFEJ5aepoOtYnJriMs3rCpPsIA8lfyKtYgeSQ3S9ivsANwlu+Y2Oarx2OgK2hg25/8A
	 MMBqa/YovV63RJYxF4JKsv3oh9XMBOgOaOswTuLEhPGMznHLVyLTXdwruoH1eZREo/bgt
	 cnqH9C9uFHHW+muNVhfdrMwidPm01zLaCdB8bkbce2+t6oXwc1wRwfOq78bO2FBbzfg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798543059;
	bh=5+8nNdg0VEVvA9UOYvenWqz7Cm9/CzYe8IyuvLoOzUs=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=P59YxD52ritJX0h3Nmf+03c2yjSafXneD20YNvkNS+aVu3Y85WOozfdq+6jfYvgEw
	 1KjlvzbqI/pml1KBP+USF4dGZan2PKVp1LN7nqnYOu0cSJ7NHvUhyk7j5/c/MBpAql
	 AoovyPoq6RFPSVmkYdlFzHnVNpIzx4TFh73DOOo7Oe+OmXwZ+yqo+3gknMfv4yIIYI
	 99Q2McQb6sM1Tey1/L4p2xRize4gPFl77hSN0cgN5X/rSnBYlfeQV+hZOb+vImXS9J
	 LYkdDk9iy/6QV35KOxB2Urt0R8eCf6pHc0EP0Mb9yeQXqSaw59/SaBJtlsf+CvPbIt
	 fDsRauNOSDtvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16A3F606B0;
	Tue, 29 Dec 2026 11:17:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B6A6B49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:17:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9B69F4034C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:17:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FOfYrz6v-m7H for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:17:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3A6C84034F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3A6C84034F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:17:34 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 35DEA2C82422;
 Tue, 29 Dec 2026 12:17:32 +0100 (CET)
Message-ID: <d623f68b-0896-43b9-8b89-97aff34fc8c3@bubu1.eu>
Date: Tue, 29 Dec 2026 12:17:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Eugen Hristev <ehristev@kernel.org>, buildroot@buildroot.org,
 angelo.compagnucci@gmail.com, thomas.petazzoni@bootlin.com
References: <20261103-b4-wpa-supp-driver-v1-1-3a9ba4cfc5ea@kernel.org>
 <23a1fd3c-f176-46e3-a6f7-1e10ccffaa41@kernel.org>
 <1ed7390c-9d6c-4d3f-ae90-e84dbbbb709e@kernel.org>
Content-Language: en-US
In-Reply-To: <1ed7390c-9d6c-4d3f-ae90-e84dbbbb709e@kernel.org>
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
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: Sergey Matyukevich <geomatsi@gmail.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eugen,

On 12/29/26 12:08, Eugen Hristev wrote:
> On 12/17/26 17:54, Eugen Hristev wrote:
>> On 11/3/26 22:14, Eugen Hristev wrote:
>>> For configuration files like :

[...]

>> Hi,
>>
>> Anything missing for this to be merged ?
>>
>> Thanks
> 
> Maybe I missed to CC the proper maintainers, sorry.

No, it's fine. Your patch is correctly tracked in patchwork:
https://patchwork.buildroot.org/project/buildroot/patch/20261103-b4-wpa-supp-driver-v1-1-3a9ba4cfc5ea@kernel.org/

The problem is: so are currently 796 other pending patches. (But we are 
down from almost 1100 a week ago.)

I'm afraid there's not much you can do besides being patient.

> 
> Eugen

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
