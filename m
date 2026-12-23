Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7D5606A33C
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oz2Mv3z2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C294D6063E;
	Wed, 23 Dec 2026 11:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fPODOZbnEZVf; Wed, 23 Dec 2026 11:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D7EC060B15
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024931;
	b=gmaSxvNKlhqxAP8R8+g5x0yMXUk2Tzu0c3HFZs0FLllQS2BACsllH1VM0ykdy3bfnjyj
	 CF+NP0abeC+HDrHp6p6QpdWOLOLoe0FRfm7qHbnUPxoeJOpPrIuLbUpwTmbQSpcbark7x
	 /ciis6ZjyFt6yIDWo3IrzqiNpJP+6UlROjw6PCURkaLDzvMuU8Ex7Sj2mdQPwChWqJaAs
	 /6g/ZY5bUVTUHBDulkJVnnzZAfXLuiwwGmuppt5t0HR7sT9oYLLYTNer1gBeq+tSapDjM
	 MWaAMqXCsg/5OjMHJREfuAZJi8be6cfw6BO4zMwIPtOwyxUruTnsGoTwjSJv4HrA8Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024931;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:References:Content-Language:Autocrypt:In-Reply-To:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=O/dgfFea7cfOeBCvuDFWw2hduFRocz/ubfe3DVNeNJw=;
	b=qsDHD3EJ8jbnOv2/0ENMbxvJ7+QwXuDrmRJ9a6jCdJUVD46NJIzdwx7Su8CZ1HfXQ6Hq
	 Cvthj0E0G9wN/6opI9hf8cuEfXUtMfOnbDxR7RXWNbg40Lx16arUP+YgUNJvzqXvYpsyn
	 gBrT+a65Zjf0O8laBLjdMgn/O0JFHPA02BGvzUVnMDl1Gv9y/FJrCoHwtyI5LLsYstL48
	 VmS7nOEFHre6n24ZBeumw6ls0AdUi478gOFd42NVsaPKveeUXD5EqiTdy9Giv3PJyImeQ
	 oWjspkn710g+4f3WNiohodQ2QFftH5vkEc1sOeU2WStbMWqWUi6a+Jk3e99iIKaUi/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024930;
	bh=O/dgfFea7cfOeBCvuDFWw2hduFRocz/ubfe3DVNeNJw=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=oz2Mv3z2gwJOAE7NhAhPpC1PxxSL4oLUWq/ClsbOY65e98ODVEcqVlpae6Hc8Xs6B
	 PT3oADZRjPWQzNTj/Q3NfHoCa+kaJRFjp+PKs5g3DFLk6++IkkM8YiaZHRQPGL5yTo
	 rSwsK8Xu3CDe0DTztpJx4Un7XF3RdODQYJi6HRzFZYtcURGExlMARVQSNjd4TRPpno
	 mkVk5xKwvoC7AMEgHiq9E/wQ6+kut7OZhx7btSi6THLBxuOg7UJFNep7T1NoyI6/vI
	 HqYLOub/FVp4OM/N1nqUn254Qm3cDhgAkF3/udhjn+y3wJrNSU5/wj8b4x2AtCdR/x
	 d9JvuOnuojyrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7EC060B15;
	Wed, 23 Dec 2026 11:22:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 001C075
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:22:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DA19D402E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:22:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IrpxuDXqZtOo for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:22:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8B92440120
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8B92440120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:22:06 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4efa36da9ccso1056434f8f.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 03:22:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798024925; x=1798629725;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ndAibFWOY9BMaENNRorNX+cutJKTh8ljxZRNL69wqUE=;
 b=QmYhoAMK+tZPG49DkQbMOojpCjS6Qzn8WMsXFiDSSZclHkdgbtTqOh0yDHIo5v05nT
 PX/jR5s4S/obnUB6APdrO7wXonXiQndbTCcUZ6A7booEEuGEhXKx9I12ekAjIwxU9u/j
 +7PQdfMKqePRjxTBVT0r0blVKEH/C7fMiN0Gv8Bo41/0jZygq6Z/VGxXBg0OI1YD1Oyh
 lzRRHMYNdvGGEwDr7nTo/6+AIS1k/jMqC0Y9euc2NCURsYlhix1UnV5MdPvPwpPx0Q7N
 PMhhyFw1Pzi5IkpdmiF2hG3t1mLG+UXKFH9QRV0o0TeH8550qou8vk2xIEWUOZoy+gOy
 7DQA==
X-Forwarded-Encrypted: i=1;
 AL+hErEdPj53cMOZfwjCc1ONp6NQMihwJtPzVX1CnFSTCQKFTsXXtf2rGTg4K4H+prNyXNJ764pPWsvvW5I=@buildroot.org
X-Gm-Message-State: AB4q+uHmN5VWSHaZzrApybTgRMhdTqPv6DQ3+wQkNdp9CXgMq+rBBTo4
 qujgJxFUrgyFqaWpY7dePCtFfSjrcd6rpJnoHQsgXEEN5zMOupO2WwiIDz4botnhtpI=
X-Gm-Gg: AZFdTZetYNPZP2LCoOEj54t6gC6NH7dt0KLoLzu3FL/XvYB+fdrwV2hAnsWUOtS2aGd
 zmQVseYgFexE+F95vq6LakrJx7Ndxp98TX+2OpOhyVz0Z7goreCsz+nV5L9iPVG02X6ZJxmz7Hn
 eemV8Co2s2ABYsVil7VG27QLgixY8SvgHBwbJmG+JUKjY2NrwjuJ8KNeFCwv1HaO7MF07Q+ujjG
 oCBaP0yONV4crpYpLgTvv49G0z0Vps8ImazNX6NYvG/RtI3UQURb8fouNXqDM8ILCqJpTSX9sQz
 3/yODVShD531DiiWIH5Oora7n8DQojODd5V+KT2FM1SlWzJ6SAcsK1dQFcpRkt5V5PCA7LR5fS3
 IfwQCXayNw6xZOnbQE5gxpu7dqFjuJGhfXWUFAYVK25G0V3OiFrLVfLhAiQdS0ugwteNgVaRiFH
 pfWdH6WSBW4j/wQGI+0R2aLkjQWzxCItRNSvEIQ9R+nRUeVD9oXNulGCMvgLcJrUVWLZd5dfFUR
 uGAy+DJJbn8zf5QhAvKPbPZP11bA5JDMPv1Lp0UGa+7DAlus2UK6h5Y0y/ZeomtD3rxIy6/OF22
 wwATC8HT7DuHscW7zUPR9vF7DW3eWK2PdqRjgLoMIkqktFy42WeMcZU=
X-Received: by 2002:a05:6000:2584:b0:4f0:e9f:901b with SMTP id
 ffacd0b85a97d-4f00e9f9094mr8859955f8f.55.1798024924787; 
 Wed, 23 Dec 2026 03:22:04 -0800 (PST)
Received: from [10.140.0.3] ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13f133095sm3721544f8f.14.2026.12.23.03.22.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 03:22:04 -0800 (PST)
Message-ID: <e2f2cd96-9d17-4971-854c-7cd4d4c54571@mind.be>
Date: Wed, 23 Dec 2026 12:22:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Titouan Christophe <titouan.christophe@mind.be>
References: <aY9Eu3230TANCBka@waldemar-brodkorb.de>
 <20261219102632.365778-1-giulio.benetti@benettiengineering.com>
 <ayZthsvmdwrUgzyn@waldemar-brodkorb.de>
 <20261220222842.3326082-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US
Autocrypt: addr=raphael.melotte@mind.be; keydata=
 xsBNBF9jhjsBCACmkrLRBR22D1FiSlmQGKiSPPLY0lAYe6/DnBT7OsgiGIOWqmQL1ryGJmxI
 9PDMDGEBngJ6RyrsVlREt7ugoBEg75CrtYwXdTCB40fEPweceHtWwAQoOS3MDgFhdvd6uZvl
 YWenR6RcbCo/LZaV/novslE1eCnADNChMOkp8jTAA0K2jIlEYexrzO+G3CcrKmo6naVxn56r
 dn0kLnff4f/wvj+1l+J7m6GVL/8ckQ8fVQagLxQ5LHoxhIcOxKH1IEzf+gri/e+16gka7bWE
 4QUCEeGo/pBYysLinUP/6ArAmWoZXfGH3S0HiLBc/Yf4klnJ1nd6vZmxYKppOmy814+tABEB
 AAHNK1JhcGhhw6tsIE3DqWxvdHRlIDxyYXBoYWVsLm1lbG90dGVAbWluZC5iZT7CwJQEEwEI
 AD4CGwMFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQSjAZBvHnwkHJEj52rDTCsxdUfmrAUC
 ak+EAAUJDM0xRQAKCRDDTCsxdUfmrAq+B/9jCJC+OUOxt3t4W/Iorf6qbMWf2LyX9fnhCwfJ
 j4D2n9sZZZQzhQWvbgadZdfRigt6G0CXbQeomPRpSqjiI03ZK949++CXnaOY8eUkyO9a+LcK
 ldAg0Tnn6b8Ctzmz26Ad92fgjXHGApyWlA8eOdlJq7v2QitsETy2WfW/W+OUU83eDpdE6x9k
 xQKWiCoxYEpRqBYrKY5gFS7gMC2SzjBoscuY2XZHpdWeTWjgJkPyJrsAsgL1m2Tqr1YFp0Sr
 A5oZDtUbL1pr/ds7s4t/hpnjFlFaVFmOsb43MeXV8fb8SVYEzKzYKY5Tf6oRgwiWVR6QphOl
 V0oUMxLmLT+TifE0zjgEak+FQBIKKwYBBAGXVQEFAQEHQBGpVdJ784oGuZ9UHdNMBh+D3Wxx
 Tuhm2m4PM12o6UluAwEIB8LAfAQYAQgAJhYhBKMBkG8efCQckSPnasNMKzF1R+asBQJqT4VA
 AhsMBQkB4TOAAAoJEMNMKzF1R+as9sAH/0u4E/aKnSsc2k82/mWbgEVhVtPuKHxF5vwbWEz2
 CcPluDN2VruhYXaEMhn6iIGHaiajq4/6vytdJowQZ4s1vlP4Jea5/iuIJOvQo9pKI1V2/l3S
 Ji1o934tEkF6F4wV2tLiPW19Iq0Rtgi0hlrdQfw9Iqx4Y1L8zH7iXNHdHQdEkzdg9f6o6Vn+
 e8MaeJfN31TxQEJWyJjRYa0mlWOLwmlUz14EYNgnXhv/hKHdBdyJ/9f6HWn6ZBRHQiS3+Tx6
 kt2XcCDBF9w5QI2xoVTyCUchbN7vSiEx8H5vhl5Pwjf9Jzw5ts5XsCZnWZEAVCyNjTb+UwfO
 37Y2HGJAe9GA0kM=
In-Reply-To: <20261220222842.3326082-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH] package/libfm: enable udisks support (for
 2025.02.x)
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?B?UmFwaGHDq2wgTcOpbG90dGU=?= <raphael.melotte@mind.be>
Cc: buildroot@buildroot.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLCBBbGwsCgpPbiAxMi8yMC8yNiAxMToyOCBQTSwgR2l1bGlvIEJlbmV0dGkgd3Jv
dGU6Cgo+ICAgLSBUaG9tYXMsIFJhcGhhw6tsLCBUaXRvdWFuOiBjb3VsZCB5b3UgcGxlYXNlIGJh
Y2twb3J0IDQ5ZDFlYTkzZjcKPiAgICAgKCJwYWNrYWdlL2d2ZnM6IGVuYWJsZSBvcHRpb25hbCB1
ZGlza3Mgc3VwcG9ydCIpIHRvIDIwMjUuMDIueD8KPiAgICAgV2l0aG91dCBpdCBwY21hbmZtL2d2
ZnMgY2FuJ3Qgc2VlIHVkaXNrcyB2b2x1bWVzIHRoZXJlLgo+IAo+IFNpZGUgbm90ZTogb24gMjAy
NS4wMi54IHRoZSBkZWZhdWx0IEdUSzIgYnVpbGQgb2YgcGNtYW5mbSBkb2Vzbid0Cj4gYnVpbGQg
d2l0aCB0aGUgZXh0ZXJuYWwgQXJtIEdOVSB0b29sY2hhaW4gKGdjYyAxNC4yKSwgbGliZ3RrMiBm
YWlscwo+IGluIGd0a2NlbGxyZW5kZXJlcnNwaW4uYyB3aXRoIGFuIGluY29tcGF0aWJsZS1wb2lu
dGVyLXR5cGVzIGVycm9yLAo+IHNvIEkndmUgdGVzdGVkIHRoZSBHVEszIGJ1aWxkIG9ubHkuCldl
IGhhZCBpbml0aWFsbHkgbGVmdCBpdCBvdXQgYmVjYXVzZSB3ZSBjb25zaWRlcmVkIGl0IGEgbmV3
IGZlYXR1cmUuIEJ1dCAKYXMgaXQgaXMgc21hbGwsIG9ubHkgaGFzIGFuIGVmZmVjdCB3aGVuIGJv
dGggZ3ZmcyBhbmQgdWRpc2tzIGFyZSAKZW5hYmxlZCwgYW5kIHdhcyB0ZXN0ZWQgb24gdGhlIGJy
YW5jaCAodGhhbmtzIGZvciB0aGF0ISksIEkgCih0ZW50YXRpdmVseSkgYXBwbGllZCBpdCB0byBv
dXIgMjAyNS4wMi5wcmUgYnJhbmNoLgoKVW5sZXNzIHNvbWVvbmUgZGlzYWdyZWVzIG9yIGEgbmV3
IGJ1ZyBpcyBmb3VuZCwgaXQgc2hvdWxkIGxhbmQgb24gCjIwMjUuMDIueCBhdCB0aGUgbmV4dCBi
cmFuY2ggc3luYyAoY29uc2lkZXJpbmcgdGhlIGVuZCBvZiB5ZWFyIGhvbGlkYXlzLCAKaXQgd291
bGQgYmUgaW4gYWJvdXQgMyB3ZWVrcyBJIGJlbGlldmUpLgoKVGhhbmtzLAoKUmFwaGHDq2wKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1h
aWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9v
dC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
