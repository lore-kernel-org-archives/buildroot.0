Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2DD606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C8XdmGaB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2186140352;
	Wed, 30 Dec 2026 04:16:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FjrzxzL7bB1E; Wed, 30 Dec 2026 04:16:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3CD70404A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798604213;
	b=DSEmzi7JLS+VLgZ8ewnMXsf3RDLafO+Y1lyp7Ndvnt/QUnLbfK8Ps8Kewlo5soWwh30D
	 PRs93u3qJCnor0xvoEV4MhF08uufALewFBgo+q6NlsxS6CPPgqgAas0j0snVFHqOHHXHs
	 FUlSQFSBUZFkuesRhDRipC1N+7v2mT6DFFJ8OR1LWD6Dk+v4HBwHhVhT6rKAUI5r8z0ES
	 yc4i3LsgiZ6TojAqoF7ZHgK+eJlLhMHvQ7yn+4iy0YnjRsM1jduMJPtxEZN8I+6mm20UB
	 8uM04Btv+xDLhDTkkEHY1bb6lwevnCZOOKb9IQDQg/MUdwce28evlGDFU/I7nGrBxeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798604213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:Autocrypt:In-Reply-To:
	 X-DetectorID-Processed:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Flz/2rRSksaCUdTt0bKQbNnrOFqdEDXjDsaAKNTJ0Q8=;
	b=eX9pgSEoDcAEn2j2pu66VWsg3d8aP7esGte3eD1iqoeXwermbUTMswqiQCR2sEQsu59q
	 J3vRZPbB61tOCvWBokEK2sZQ+d6qsa+9SUeOXHoYWWdB2ivWtyeTHVLkvRnC+SzO3iq8G
	 5ALCcfb9J2/rhDSmf1Xe/kcl/RIvzGMyQyXlg5wZA5nXJ1rw4sx/xMNTztKb02wieTbBu
	 dwI1Z+YfmRSHvBnssRRUCq0O5oJbgUK+GhERmARaioNSPbRADL6V3l487kg7N5Ap2ELEN
	 k3HgodJoLIxm01apK5GsGUujFI95EyOb1rP0+JlIjHpK3ARHWBmgVWsWgayAd1PGtPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798604213;
	bh=Flz/2rRSksaCUdTt0bKQbNnrOFqdEDXjDsaAKNTJ0Q8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=C8XdmGaBQsGyg8Q0Sg05kQp68JgV4iA32sv6taDJlbuzsMBMbPg+zQ1gu/gfnQr+k
	 XpUW0Fnn9g4I/F7yUnw1WV0oeLlXBudfG7M9Mt8NZAHuWZpwdWa5epAlq37O88SkcX
	 SOdh2uaUxKUjFdzOcE0EFDgSo2nrJWFbe+P/ydMt+vKw1Q9+sdiWAdwawEDAMu18Mp
	 u48vYNE/aiK3IIL+y+YhvkY5uqNHybGdNRUe+JPLW2weAz2OVuU3cP5+/lIM2CvIza
	 /ZadSVZ8nm5jLbatM61nDkqO8AWRiUgzH3q+i3Ys6h2R+ZdNTu9ukO2agAjC3T1+/N
	 4I2HqEc9Oe/yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CD70404A1;
	Wed, 30 Dec 2026 04:16:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 324943F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:16:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 23CA880799
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:16:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N4_phKTBlAMY for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:16:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CA6B18075B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::662; helo=mail-pl1-x662.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x662.google.com (mail-pl1-x662.google.com
 [IPv6:2607:f8b0:4864:20::662])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CA6B18075B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:16:50 +0000 (UTC)
Received: by mail-pl1-x662.google.com with SMTP id
 d9443c01a7336-2f7a7d28898so42495375ad.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:16:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798604209; x=1799209009;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3ZnLfB8HsPKyYKkoLtEBTKZgWsnJ23dL+57mD5UqImc=;
 b=lGkulAHcBzjU5ZEwaKK/fIvi+p8Ef7T2YO+XjEAGR0VhOZVMxmfEyMkB8WdvIjn4bw
 o2javcQiB7BRSt5pog+GW6Fh0O5j9ngZn394ZaiET4DxoZIEt7GD8N2w3kj7ckQzvrb7
 pTEPIaSRWVQc3W5gOZoAuUVuEQO2ywyQXdpzne+bfVg5obVtQ0jaEoitfVjXZ42tl//2
 Kw1c6kcPZNW9Q4c90ToFisgPsYF4o/MTF/lkgflgIgsiv+oH1hAvtM9XRpxidn3bqcOW
 4LneIFC/+7MddYD20meoO+3Kmt08YGbWg4+urwPiskGj37L9wqSXcFgzLEZ6GuILOA2E
 03UQ==
X-Gm-Message-State: AB4q+uH9k+zdHGxHODjlHccjYs2/GSH6QsG5fR4EbQ7che9NImMQ/F9s
 VX7t3dMy+HOvMOGLvFFp19GEAZI3aKMLQSyDTjQ8NKn7ALmGvGVVsHlUeBHRe21d/7nUmxq/dTA
 C9ox+G8Vk9xyrbRnNHtlld3Mb5CGk4NR1d6aFMOnFKYO1/dI65L9qhtGyFOtFYZZKq1dj7wEjM/
 UqAbL69/0GUrEiyJzgUwHWsbbkDTufRsOO+Pe4lrnP6IexppJd+DEWm/EIw89df/MvpTodxsioX
 QVa1Hagfs3H/27I3Q==
X-Gm-Gg: AZFdTZfmk70hrADRH6Vas/u/I/UdQ0t1DmeRIHhc8s1iQeYfkPdQL5v5NDSBkY+EwJ9
 krfxGh/Vz/kKoVNKn4S+XMXd7Ui0XSh62uxzN03FQtpPOtEFobxKkcLoGwp1EhG3xvFb4nzHmsT
 joUw68ZSzbiVvYaJR+iDi9qq3Sz1C8q3gHW8Nih5t0q6V3bgMVz2zyc1QWUTEyfJadi1VPNSCUa
 TYbHU/yc8p8daypv76771d/uOZwzujuCH2B2rVLAOtBAJBO90ljkUg0sKiTxg7Zqvu/C0MNpJ5X
 hbQ0eOrA2fb/tH34fRG4AGeEHz5x8yffhwI3ryz3iLbeVJBjCU1B1ZOgaNRriaoT2O0ylnu2Kop
 yqOgrXQCJcc0pqlXwCbcKl+9iJ+EMRk24ziy2TsX82kKhhYkZxMS1IFONGfDWpgj9Aem0aanw0K
 PmFCowg1R1Bx5jzTmRTDmf1YD4nriLGX3Tlurd6NSG/hMIpwr1uFqB0Q==
X-Received: by 2002:a17:90b:380c:b0:3bc:3119:10f9 with SMTP id
 98e67ed59e1d1-3bc311914d4mr11753105a91.0.1798604209347; 
 Tue, 29 Dec 2026 20:16:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9b0d4f4aasm23721599a91.4.2026.12.29.20.16.48
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:16:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38ab6e9c69bso7054765eec.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:16:48 -0800 (PST)
X-Received: by 2002:a05:7300:d709:b0:389:cc82:330b with SMTP id
 5a478bee46e88-38b2782e54emr33110019eec.24.1798604207653; 
 Tue, 29 Dec 2026 20:16:47 -0800 (PST)
X-Received: by 2002:a05:7300:d709:b0:389:cc82:330b with SMTP id
 5a478bee46e88-38b2782e54emr33109982eec.24.1798604206888; 
 Tue, 29 Dec 2026 20:16:46 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d297552bdsm64694031eec.11.2026.12.29.20.16.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:16:46 -0800 (PST)
Message-ID: <d1d9fe94-973b-48a3-84d8-b4f61727aa59@broadcom.com>
Date: Tue, 29 Dec 2026 20:16:45 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-21-florian.fainelli@broadcom.com>
 <179829401605.3112765.16039548282849938632@benettiengineering.com>
Content-Language: en-US
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179829401605.3112765.16039548282849938632@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 20/23] linux: support custom logo and
 devicetree files in out-of-tree builds
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 6:06 AM, Giulio Benetti wrote:
> Hi Florian,
> 
>> +rm -rf "${dst}"
> 
> The helper checks whether the trees overlap, but accepts an unrelated
> existing directory. I passed it a separate temporary directory
> containing a marker and the marker disappeared. The nested destination
> was rejected correctly. Could the caller create a private directory and
> the helper refuse an existing destination unless it can identify a
> previous shadow? Replacing a nested board.dts in a fresh shadow kept the
> original intact.

Good point, thanks for trying it. The helper now only wipes a 
destination that is absent, empty, or carries a marker file it wrote 
itself on a previous run, and refuses any other existing directory. I 
checked that your separate directory with a marker file is now rejected 
and untouched, that regenerating a shadow works, and that the nested 
case is still refused. The caller already uses its own directory under 
$(BUILD_DIR), so it did not need to change.

> 
> On 21/23 (package/linux-tools: support an out-of-tree kernel build)
> 
>> +LINUX_TOOLS_KSRC = $(LINUX_SRCDIR)/tools
> 
> I built the GPIO tools with Linux 6.6.166 on x86-64. The objects were
> under build/linux-tools/linux/tools/gpio and the source tools/gpio
> directory had no .o files. lsgpio, gpio-hammer, gpio-event-mon and
> gpio-watch were installed. I haven't exercised a GPIO device or the
> other tool families.

Thanks for testing, and for confirming that objects end up in the build 
directory and the source tools/gpio stays clean. I have not exercised 
the other tool families either.
-- 
Florian

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
