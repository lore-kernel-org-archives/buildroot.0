Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6B4606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fb3xr/0N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8824C606CC;
	Tue, 29 Dec 2026 22:41:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eF5E3ZuK_GjB; Tue, 29 Dec 2026 22:41:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8DD95606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798584067;
	b=WRygdAfJ2hY04kCgrGGrFvkMrTG16gLxkWhTaa/uDHGnh81SdbCRPX2C4+XCTO0M+fHT
	 dkJO+g2YjR5yaFtd7KLlHQuMjXuly4RtaYs4bEyJCTXW8T3pVQaxwrlGqx0E42oRJNY7A
	 JRS99BorIfAqlqzUUm0zoLQVTMP1wKDf+iYJqyVid1I4gGD0d+MzTu+Y2isBoFFWl5npn
	 stZIqZHbR5sQvUpVgYKKwRJVorAF8osu0MDCxN3+v4PMjaayhsvWDoNxyqIwvL2bIVql+
	 Y33ENbO0aaHjEvgV95VQ57G7vADeHi5VXfdsgD7oPS81wpZVCJFFcrnP6Vn66jCNh8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798584067;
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
	bh=XGMLDnC+GtOAtbHESvrVpDgpupBnShCzYO/e/a1IVOg=;
	b=XoAPRlO8qahMuOHal3twkV397NRo7jppVX5FMGzxA8XlYOBzuTgoHOv/4/WSYo5tmJaz
	 FumO3SuPhcrRc5oV0xBOaUbMdVJv1qn9nbaCcajZyfmWpO51YNh+RT1UxpBneZisu39g6
	 uJ4QWSXDuXPu7SnPBdhcBri9qrhA1RYrar4LXHQKA5MsSB0k2jr2ziLkNAjSizU6ZKtT+
	 L7W1pArGIHaPzeXZp95/RA2Myl9boDxtgnSLrcK80ZGcfVHR8+n+9cqQ0H2eGuvqzY0Qg
	 RYJCyCweGFiOOsr0/U0GjggmBe/mONqwSX9OrlOy2GVo2n6UTavKDUtatrjfVuaYzPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798584067;
	bh=XGMLDnC+GtOAtbHESvrVpDgpupBnShCzYO/e/a1IVOg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fb3xr/0NDv6qcKhQbDeQYkDLdNR62eqJ12pZ95xzQU8b6T60+FJ+3Gg1EF2VccI+N
	 RH5uAg+ysfD9K1LtZw+KVFyizcOYD1CqF2TahlN41LCMzhG9WXRYKaliQwA6IrtGd5
	 SHNZIxfvg/gSNWNW2zV9pxDb96y2IxBhaRhVtppSq+nYrPciqIOczLA+ju2c6LFlbg
	 3pSAu4aGHa8JUWRzc2RjyNa+6nKDGSYin9yAs9M7GlbsKIGmOcnlXCohAL9YyFlAHZ
	 QOIoqPMBRPeeQpWSbo3hN/7Ozim9m0DAOt8hC2gczwTQvdx+qYU8iTgDJKw1XoUziN
	 wkURKGhEKYhyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8DD95606D7;
	Tue, 29 Dec 2026 22:41:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4CA9760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:41:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D64D1606D7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:41:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4505ksXW3giu for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:41:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C6EB7606CC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::562; helo=mail-pg1-x562.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pg1-x562.google.com (mail-pg1-x562.google.com
 [IPv6:2607:f8b0:4864:20::562])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6EB7606CC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:41:04 +0000 (UTC)
Received: by mail-pg1-x562.google.com with SMTP id
 41be03b00d2f7-ce3ef8368d2so3866245a12.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:41:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798584063; x=1799188863;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=QUDocHJvzb/ZUWd9lUiQA9zzTLIh8zTygxDFl8ikO6E=;
 b=yu6ov9nv14ItKOCkdHxltCVctWNv4kXg07Jmd8fVYypNasTBYKV2HDT1OexzNnBRhq
 AhMXBKahGEXJdBNLpgZvMWE93iZcImyQoYGywmgeTT8vpQYE29aF5tcl+zNKqUCLLSwT
 /wVZosm6pgfrIpuGUqyDSFTTOQlYBNmPd9K0CBrUpBfJv+KG1pbigo32UMaGjkzj+R7L
 wnUke5oS1jFO+Jr/QgDh5JbMK64rGFPfM3+H/MN6Tb4jcvlOSnCFSmo78SZy65VKb5m2
 XK9Z9NGU4NVfJWCsWKmsgU5M+D4JXXSw2wnRMuGY38sY+796Hb1TVxBqlgSJwOaXZuYT
 VIJg==
X-Gm-Message-State: AB4q+uE6zUnVbifBril2pMm/2NX39c0uBIP4EM1pfxJpUsz9sDozFxXD
 Z8ZUd3VhmdRHFaVOY3ojtVmoNU0+ltcdwdoWw6uZgy12I4fRDSs/KgHtZIbxfN+gZ366IyfU64z
 zPk7gYpXlcQrcWbYWWTmYCsWVme4X6+8/b6+V6BFBmkQzO/4J0xkaoDdjfQQ7bSjoak3xpG1BDL
 /i2QmN36bvJ+HQuPb3x39tUt3DFKQ2LwMZgA9+cN8atCc9Jylvxns8EOe5jvZh1EW29oqWL1usM
 7u/+ZKup3fe1o8jkw==
X-Gm-Gg: AZFdTZeM3e0HpNKV1l/C163WPyOj5olsgn54J0I29yQJ2ytpHK+QvIQg8xKY4472WUu
 o1p27tI8hgmhBD5mBeKteQ31I9UX7kBrBBbeURUmuXO0ZTDZoIlzdW/uQ8K67/5LBzTRAyG4uLc
 A3ckUk6XpUhQF/kcWIp+M1u/AhIj6V+qs6tWGoAMEmInhiZ23ZCX+y8iV2QuHpcJVxODg7/OYLE
 r7kVEVcauBXHd0Cve4gocTinmPfvVGbDkT1uDXWpIYHwdnTrqUQDh13CzXLqmLg49URLodb2gGb
 sLnQNzN6fkhYPIUOcNGRyXl6sVYVkdECDaPgeRgNbLDA4CXD/9LUQCtLtOOYCQsZsWs8ctAYWsT
 mRt0wWzPR12D9dCLp+tUdiXZ2WD1r7+YM1zgIOmcj2b14EeplQXBWzL9+w2nkxunHWKSSmW3AZA
 Y7IHiy7IXQZu/wVBdKmcvfYFQtmiKIobIQULb5kDfPaH3pyGGk0os=
X-Received: by 2002:a17:90b:314d:b0:3b8:84a7:d71a with SMTP id
 98e67ed59e1d1-3bbbb4424d6mr12042199a91.15.1798584063472; 
 Tue, 29 Dec 2026 14:41:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c7bc52b1sm22488017a91.4.2026.12.29.14.41.03
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:41:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38a9cf1534eso6603437eec.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:41:02 -0800 (PST)
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id
 a92af1059eb24-1c9b9c97489mr24386875c88.5.1798584061586; 
 Tue, 29 Dec 2026 14:41:01 -0800 (PST)
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id
 a92af1059eb24-1c9b9c97489mr24386840c88.5.1798584060890; 
 Tue, 29 Dec 2026 14:41:00 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm91116628c88.12.2026.12.29.14.40.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 14:41:00 -0800 (PST)
Message-ID: <1bb5f259-4bec-436a-b266-effdfa2c7c96@broadcom.com>
Date: Tue, 29 Dec 2026 14:40:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-10-florian.fainelli@broadcom.com>
 <179829399094.3112765.3340051571898204560@benettiengineering.com>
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
In-Reply-To: <179829399094.3112765.3340051571898204560@benettiengineering.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: Re: [Buildroot] [PATCH v2 09/23] linux: build out of tree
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8yNi8yMDI2IDY6MDYgQU0sIEdpdWxpbyBCZW5ldHRpIHdyb3RlOgo+IEhpIEZsb3Jp
YW4sCj4gCj4+ICtMSU5VWF9TVVBQT1JUU19PVVRfT0ZfVFJFRSA9IFlFUwo+IAo+IEkgbG9zdCBh
IGRpc3Bvc2FibGUgdGVzdCBkaXJlY3Rvcnkgd2l0aCBsaW51eC1kaXJjbGVhbi4gSSBzZXQKPiBM
SU5VWF9PVkVSUklERV9TUkNESVIgdG8gYSBkaXJlY3RvcnkgSSBjcmVhdGVkIHVuZGVyIG91dHB1
dC9zb3VyY2UgYW5kCj4gcHV0IGEgbWFya2VyIHRoZXJlLiBNYXN0ZXIga2VwdCBpdC4gV2l0aCB0
aGlzIHNlcmllcyB0aGUgY2xlYW51cCBydWxlCj4gbWF0Y2hlZCB0aGUgcGF0aCBhbmQgcmVtb3Zl
ZCBpdC4gVGhlIHBhdGggcHJlZml4IGFsb25lIGNhbid0IHRlbGwgdXMgd2hvCj4gb3ducyB0aGUg
dHJlZS4KPiAKPiBJIGd1YXJkZWQgdGhlIHNvdXJjZSByZW1vdmFsIHdpdGggdGhlIG92ZXJyaWRl
IHNldHRpbmcuIFRoYXQga2VwdCB0aGUKPiBtYXJrZXIgYW5kIHN0aWxsIHJlbW92ZWQgYm90aCBt
YW5hZ2VkIGRpcmVjdG9yaWVzIGZvciBMaW51eCA2LjYuMTY2Lgo+IAo+ICAgICAgJChpZiAkKCQo
UEtHKV9PVkVSUklERV9TUkNESVIpLCwkKGlmICQoZmlsdGVyICQoU1JDX0RJUikvJSwkKCQoUEtH
KV9TUkNESVIpKSxybSAtUmYgJCgkKFBLRylfU1JDRElSKSkpCj4gCj4gVGhpcyBjb3ZlcnMgcGFj
a2FnZSBkaXJjbGVhbi4gSSBhbHNvIHRlc3RlZCB0b3AtbGV2ZWwgY2xlYW4uIEl0IHJlbW92ZWQK
PiBvdXRwdXQvc291cmNlIGV2ZW4gd2l0aCB0aGUgcGFja2FnZSBndWFyZC4gV2Ugc2hvdWxkIHdh
cm4gdXNlcnMgdG8ga2VlcAo+IG92ZXJyaWRlcyBvdXRzaWRlIG1hbmFnZWQgb3V0cHV0IGRpcmVj
dG9yaWVzLgo+IAo+IE9uIDA2LzIzIChsaW51eC9leHRlbnNpb25zOiBwb2ludCB0byBwcm9wZXIg
X1NSQ0RJUiBhbmQgQEQpCj4gCj4+ICsJCS0tbGludXg9JChARCkgXAo+IAo+IEkgZHJvcHBlZCB0
aGUgUlRBSSBodW5rIG9uIG1hc3RlciBzaW5jZSA2ZGY0ODM2NTYwIHJlbW92ZWQgdGhlCj4gZXh0
ZW5zaW9uLiBXaXRoIFhlbm9tYWkgZW5hYmxlZCBJIGNoZWNrZWQgdGhlIHByZS1wYXRjaCBob29r
IGFuZAo+IGV4cGFuZGVkIGl0IGluIHRoZSBzb3VyY2Ugc3RhbXAgZGlyZWN0b3J5LiBUaGUgc2Ny
aXB0IG5vdyBnZXRzCj4gLS1saW51eD3igKYvc291cmNlL2xpbnV4LTYuNi4xNjYuIEkgaGF2ZW4n
dCBydW4gdGhlIEFkZW9zIHBhdGNoIGl0c2VsZi4KPiAKPiBPbiAwNy8yMyAobGludXgvbGludXg6
IExJTlVYX1ZFUlNJT05fUFJPQkVEIHNob3VsZCBydW4gZnJvbSBidWlsZCBkaXJlY3RvcnkpCj4g
Cj4+ICtMSU5VWF9WRVJTSU9OX1BST0JFRCA9IGBNQUtFRkxBR1M9JyQoZmlsdGVyLW91dCB3LCQo
TUFLRUZMQUdTKSknICQoQlIyX01BS0UpICQoTElOVVhfTUFLRV9GTEFHUykgLUMgJChMSU5VWF9C
VUlMRERJUikgLS1uby1wcmludC1kaXJlY3RvcnkgLXMga2VybmVscmVsZWFzZSAyPi9kZXYvbnVs
bGAKPiAKPiBBZnRlciBidWlsZGluZyA2LjYuMTY2IG91dCBvZiB0cmVlLCBJIHJhbiBtYWtlIC1z
IGtlcm5lbHJlbGVhc2UgaW4gdGhlCj4gYnVpbGQgZGlyZWN0b3J5IGFuZCBnb3QgNi42LjE2Ni4g
VGhlIGtlcm5lbCBhbHNvIGJvb3RlZCB0byBhIHNtYWxsIGluaXQKPiBpbiBRRU1VLiBTaW5jZSBM
SU5VWF9ESVIgYW5kIExJTlVYX0JVSUxERElSIHN0aWxsIGV4cGFuZCB0byB0aGUgc2FtZQo+IGRp
cmVjdG9yeSBoZXJlLCBJJ2QgZGVzY3JpYmUgdGhpcyBhcyBtYWtpbmcgdGhlIGludGVuZGVkIGRp
cmVjdG9yeQo+IGV4cGxpY2l0LgoKR29vZCBjYXRjaCwgdGhhbmtzLiB2MyB1c2VzIHlvdXIgZ3Vh
cmQsIHNvIGRpcmNsZWFuIG5ldmVyIHJlbW92ZXMgYW4gCm92ZXJyaWRkZW4gZGlyZWN0b3J5LCBh
bmQgdGhlIG1hbnVhbCBub3cgd2FybnMgdG8ga2VlcCBvdmVycmlkZXMgb3V0c2lkZSAKdGhlIG91
dHB1dCBkaXJlY3RvcnkgYmVjYXVzZSBvZiBtYWtlIGNsZWFuLiBUaGUgUlRBSSBodW5rIGlzIGdv
bmUsIGFuZCAKdGhlIExJTlVYX1ZFUlNJT05fUFJPQkVEIGNvbW1pdCBsb2cgbm93IHNheXMgdGhh
dCBpdCBvbmx5IG1ha2VzIHRoZSAKaW50ZW5kZWQgZGlyZWN0b3J5IGV4cGxpY2l0LiBJIGFsc28g
Zml4ZWQgdHdvIHByb2JsZW1zIHdpdGggcGFja2FnZXMgCm90aGVyIHRoYW4gbGludXggc2V0dGlu
ZyBfU1VQUE9SVFNfT1VUX09GX1RSRUUuCi0tIApGbG9yaWFuCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxk
cm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2J1aWxkcm9vdAo=
