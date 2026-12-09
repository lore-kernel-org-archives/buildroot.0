Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0B3606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 04:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Grxz2pLw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng2qHcvK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 160F740588;
	Wed,  9 Dec 2026 04:35:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K9MVSf5f6xya; Wed,  9 Dec 2026 04:35:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3AB3240538
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796790952;
	b=P71ZjGerez1CM3t8vGAgzcXY1jWHtLJsLQi0Gg+Am77OAXD7M9lHjr9QFBBF9dLbb5Yi
	 UOEqpQiC8aVlvryt0Mu9b23j9kSkBe8YyinLWNhyNWmiOjmTfSe9Lmne8Yb2h98IScQrH
	 k+UKhwO2qPd2MR1EoQbzoJPGHYNnBZXP/hg+gwGzi3OAIf9TvHRRbYBaEPuCcwaTfI+lk
	 5aYL3o62MHpGOrIhvAhuJh5JOze5/tDQZ7y3Oivb/shkmLYfSXptDalAEcnpBBaxLyKqN
	 q9f0Dx6tS0PT7FFwJcfj7ed/jJKvsH9zwT/wcEHUejsBER0uSWb8gShRvT2TvuaztXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796790952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZHDAjSmL6LXDmTR0dR5keyuaO9S1xZPI9rr+Pz0Vpng=;
	b=N9cq+2uTc0FWEj+GQ/Ao5MvGo3KfNbSvKVmJkJ3j9zwjfpF8+IfW5qbdymRh7rsetlNe
	 cc4l9xeZdiaZ3y7M1mbVjvwPaxB0y78R5X/kRMGMcIxO2mIrRXq0veu2ZFNE6Rny025oV
	 zy7mYQkqTKFlVdqS8jdyGnYCAkEmeFmpAoGgyF8VzeEPlEOydugvubVU/V54h7CLuGxJ8
	 XNRR0Q3nnZrmtscp+JWz8JiNu7o7n9YVNydfDhXr2+rmYZmNNKRRAxmMbR0ix2AfZbovU
	 7OJagKqZTrBM1Ih+KQEoX+Hg1YwiFPXgWDy3sSBISqxPOO6cBjmi7N7vypBsI84rmbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796790952;
	bh=ZHDAjSmL6LXDmTR0dR5keyuaO9S1xZPI9rr+Pz0Vpng=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Grxz2pLwY7LTFmaAmmQ1S9JP3+dMOVhkil3dbZD6RI5Lap3qVppyDzJ7DNswRL6LG
	 12tjiWL1gi/0rlo6kJIQwEyHjE80J+rZiR9KVIlgzGZ1YkAMxsIC4E5vVr7lFfRHMO
	 lEO9U7g6hiHxixUK3k9FFzFW0WQTaoZqcD7eGnBrksZxS1WWr1mS1DY1RHEzLJ2h84
	 YJ6iq91PzAonw0F14k0KTKCbF7cBhilNBWPpJfS8bHhgwceEP1dbfbD+Yk1Yn2lz1n
	 Cz/49mpAMe3VaWr9CO1r/aALWxwG232hZBdGccm+8G4BQPkiEQb/EOTg5gejwfYpZ7
	 YlYhxEvNdoV5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3AB3240538;
	Wed,  9 Dec 2026 04:35:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C01AE1C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 04:35:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD146605E8
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 04:35:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E5oD25Hvsh_E for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 04:35:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 417D6605E5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ng2qHcvK
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 417D6605E5
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 04:35:45 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so4253695e9.3
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 20:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796790944; x=1797395744; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kiazD/t1/vEP3RqzwmL4Z07P1FbpuiCb8xH68HztLnc=;
 b=ng2qHcvKsaNuES6sCohCYWCGeEsdKspycv0NJsn4XiZfuWKfJ+UQr/hETRmoMJPqhv
 SIY1ojCjkMXawb+BuvwvQHKExfQ99EH9X/VtTH12yjXKpFp7I33cQZ6/zbyvWlJe0iZm
 Wh7a21j4n0UBNzlKEcvdS4NfyEmJf/YDamU3grg65f4OxbKgEZrfs/YgSYoNe7SkdAAa
 LfakAEoo0FCrY5Mv+Ll3BOy08BBdjnsLD7Eb/GrzZr1GFaPfiV9j5gBZjI+rhrDwrHlE
 dJbq+q8paQFsOvJklJLI5gf3H1cKdwUeCaI2IJ1vc0rKibAn0VGE4OwauYvN8jS041FE
 OUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796790944; x=1797395744;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kiazD/t1/vEP3RqzwmL4Z07P1FbpuiCb8xH68HztLnc=;
 b=oX+lHngUbZBLMMLCYksG98p+rIYokAP1up3uvoKGHlU2jOQDW1sRL4ririHKmviZEX
 uRBQ92T8rTyckPdAJXD24ogWYITK4DZ+msUs6R4DMr9godRCyCrzK7x6qCPsRptrSXzJ
 8aagLDaM+WI0uzjW0K9AA6dRdRUCyBEcCOGyKKf4QKPJMJw/BhiIxMsvi9gabaaJ6Ar1
 yjvf+l3+1iNQ4ZF03ZAY8bmMwPzOgXPy3+4KbJ7AVaO81wm/yy9CIcw7tvvW1pF6KURp
 SzXSxuIzTUzpTIi4bvhzCqQQW0rBwl6B23jOr0nYaCbiJc+oBAcM/INQPei+5UnBMxR7
 58pA==
X-Gm-Message-State: APuU4Z+Gi7V2WthiK2bGQ7B6UGPDX+o9TIpCzBcj2MI67OU1y0j8D/CI
 ZP2/PYLjM2NRiN1xKyHHmUBB4mYrR7YzjHXMSonQN9B46I0o2+clbP45Dcp+fD/A
X-Gm-Gg: AZFdTZfDbDdJdmvPdSVMBvz6yR+Zqv90ycF4k0uwjZVnSC0uDxW1ibbJ5XDpW809sk2
 1uSS0X8KWkLSnAb/UAz1QwzAV8NyPxMe0Y+eRGKQ1XBXekTULjcVeNy1huhl4P+osWpWspD0iZp
 z2EVeo8DyEfOd8lxmNs8bVvvkjqnGeTM0YAjphWpZQtV09HdMX9S0RWlDJV2yOdMd+Ika1d7M+v
 BTf5OhWsfcdq9BUwhnakceKNGd5nQsmKL+DQsKmbY/ya01iocE1kA6Ha07p8YuNchUrQk9sJcKW
 0m1Ud2aq8ELXxyLvhjMpukUjCe9qo7FlppWHLo9QYB96PpMvaOdvbx5JbXCU5uid09EhjgV9E6/
 H87NwO0jUZ+PoBalAgkgQSCUcKxHHf8s2/d0hiffeos2TB+fE2B/jlO6mwfl+r22D0kaVVPSym+
 DdxY6QHJ3F4gT9KkyS+2Nr+/nONtt80U8QBUeNCuMD5ohTwai2SPS13GIX09dyA3idhhD80Igzd
 n528m05PNB/2H7Z52G9nq+8zFnzNHYrcCbnZPBV0rmSIJY7PNw/ziv7hfZ4Hco8SJ/avSxcDsYE
 lAO/0SPoTJykIQfUyAZR+D7OFzeklmZZ
X-Received: by 2002:a05:600c:4f0f:b0:4bc:dc5:2d53 with SMTP id
 5b1f17b1804b1-4bc0ed3a567mr31789015e9.13.1796790943765; 
 Tue, 08 Dec 2026 20:35:43 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11ced1easm4616625e9.8.2026.12.08.20.35.43
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 20:35:43 -0800 (PST)
Message-ID: <6b18da9f.75c28f84.32cfae.1b74@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Wed, 09 Dec 2026 04:35:43 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-08
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-08
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 15  | 17  |  0  | 32  |
  2026.08.x  |  5  |  8  |  0  | 13  |
  2026.11.x  |  4  |  7  |  1  | 12  |
    master   | 42  | 53  |  0  | 95  |

Classification of failures by reason for master
-----------------------------------------------

                   perl-5.42.3 | 4 
                       unknown | 4 
             batman-adv-2025.4 | 2 
                   bird-2.15.1 | 2 
                  chawan-0.5.2 | 2 
        edk2-edk2-stable202608 | 2 
                 glibmm-2.76.0 | 2 
             host-rust-1.100.1 | 2 
               libglib2-2.90.2 | 2 
python-remi-2022.7.27-37-g1... | 2 
                  xxhash-0.8.4 | 2 
cpuinfo-8a1772a0c5c447df2d1... | 1 
             dahdi-linux-3.3.0 | 1 
                dbus-broker-37 | 1 
             fswebcam-20200725 | 1 
            gdk-pixbuf-2.42.12 | 1 
             glibmm2_66-2.66.8 | 1 
                  guile-3.0.11 | 1 
             host-libbpf-1.6.2 | 1 
            host-mfgtools-0.02 | 1 
                   iotools-1.8 | 1 
                keyutils-1.6.3 | 1 
               libunwind-1.8.3 | 1 
                   linux-7.3.8 | 1 
               madplay-0.15.2b | 1 
                 mesa3d-26.3.1 | 1 
                    ne10-1.2.1 | 1 
             open62541-v1.5.10 | 1 
             parsec-tool-0.7.0 | 1 
                    php-8.5.13 | 1 
           python-brotli-1.2.1 | 1 
          python-tinyrpc-1.1.7 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
                safeclib-3.9.1 | 1 
                    sslh-2.0.1 | 1 
           uboot-tools-2026.07 | 1 
          usb_modeswitch-2.6.2 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/a0f790196c6796fb7fd281b905bad840f801bcc4 |     
  mips64el   |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/a75d0ab6028c63abe31426b7c477ef1fbd56f248 |     
  aarch64    |          bird-2.15.1           | NOK | https://autobuild.buildroot.org/results/67d5460b194a5f789d6651def563881b5c758903 |     
    arm      |          bird-2.15.1           | NOK | https://autobuild.buildroot.org/results/8a5822ce990b3b74b52dff2a2142b5e0fe2bf016 |     
    arm      |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/774e0cfbbe30af592c79c8084c32cd89d2bce265 |     
    arm      |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/e2cdd7c9c8926716160ff699ad885e6b57e412c1 |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/2200863a67b0883589a4ffbdffe6e9f290b894dc |     
microblazeel |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/a06f56e2cce990def6b285744fd668e18f964e70 | ORPH
    arm      |         dbus-broker-37         | NOK | https://autobuild.buildroot.org/results/125d5a6a9fedd4222970f9dd0533a443d844373e |     
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/afa19530622882a971b012895a77ff5651a2b8e3 |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/ac2dbcfa9238cb1ce0742a7a51cf9693fc1fa99b |     
  mips64el   |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/d494813e2940a39488a92c7284b6925aa37bf3d5 |     
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/49f966ff07998179be622fa4c00b9627c35595eb | ORPH
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/d7b1fcb90b69680dbe94362a80521ece00bc2c03 |     
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/b3a44a5907bb9a64d9dc2602aff087090bacf2c2 |     
    i686     |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/209587c356185ee57103347fed7bc69c96b35756 |     
    i686     |          guile-3.0.11          | NOK | https://autobuild.buildroot.org/results/f0d1bc4041dffdc18d34b61c99729ccc7689638a |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/45aaeff0a8a1e48dd18a0d565d83a7cfc8924851 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/df9ad50a13dea5bd639a4b666cd5b308134e0ec9 |     
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/77d53f00f307f72d066cbef1200685550dc873c5 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/a36237bd8d749ba7b093c32a4cf00bc4c2a5bcb0 |     
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/84bf40c4159326e25d7fc4604d3ef7201b603f3e |     
  aarch64    |         keyutils-1.6.3         | NOK | https://autobuild.buildroot.org/results/13596ed30b3481a7ebb48fbccfad128703240370 | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/622a3bf76c00573d415740909a5b49d1108a5001 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/3df7a4e68d99a2b0854891e5ea70a4a034bfceb6 |     
  mips64el   |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/1affa374023d9d4870d2e92d30eb163dc82cb423 | ORPH
   x86_64    |          linux-7.3.8           | NOK | https://autobuild.buildroot.org/results/bd31c71d9cef5724c0e86e139c699bd98032e9c8 | ORPH
  aarch64    |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/4f48e39dd47a32e1338dd8e0cfe85c848317269b | ORPH
    arm      |         mesa3d-26.3.1          | NOK | https://autobuild.buildroot.org/results/ac7487b73ba19e9685601161ab2f340da82b612e |     
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/c1831285251e77e7bc4c278b1518f31cabf9f902 |     
  mips64el   |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/d5f3736f61fbc6c892cfb5c538e3389842affe2d | ORPH
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/1249ccb06610dcb6a943b5ef58f5e22c9e25ac37 |     
    arm      |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/670fdf7c91dd468aa9877ab53dec3252a8b45b70 |     
   x86_64    |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/37644d5b0900d580c84ab23085d976c379a6bf65 |     
  mips64el   |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/2a7968354a3d3f2d17d2922b298a9a920e10680c |     
    i686     |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/206d1b209f92465ca6aea072f9e42034af58436a |     
    arm      |           php-8.5.13           | NOK | https://autobuild.buildroot.org/results/2ce24f5e1deeedf67de4e72b09142f022f6510f9 |     
loongarch64  |      python-brotli-1.2.1       | NOK | https://autobuild.buildroot.org/results/13d8706639c9dc88fc136d2f20fb065d493d59bc |     
    arm      | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/4bcb2c77a2abe3ae85ed249acc8b7a0d420b7a8e |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/b2dedd5d65859b5f15768381856c3e62751d3135 |     
  mips64el   |      python-tinyrpc-1.1.7      | NOK | https://autobuild.buildroot.org/results/4d47414b7af8ee703a84208fca1826f89363135c |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/e507bec2786959a5b75fd7dd1d61a5b5ffa094e3 |     
    i686     |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/f9d668ccb9f90737891607799bac29b7be11c506 |     
   sh4aeb    |           sslh-2.0.1           | NOK | https://autobuild.buildroot.org/results/e81032e695cd43cc2a7def6fe8f8b2bd08d1fdba | ORPH
   x86_64    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/19b487966a6acbdb6f679912276450d5d5b3d8d3 | ORPH
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/c31c58e87064a3a4fcc357218c9aefb12cad926c |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/b543989c84aff20a7a1d3c6fd03d5553584485e2 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/2eda451149c6f36eb8349d6da4b94f4985e47623 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/eceaf5782b3d8679e56cf6045b995353f10faf1d |     
  riscv64    |      usb_modeswitch-2.6.2      | NOK | https://autobuild.buildroot.org/results/ee3efce185cb7a6465e5d87d2551d827f714b172 | ORPH
   x86_64    |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/f5e0386b87fec22034b5a00b601eeed9438c0dfe |     
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/2066ba8f535bcc7b6a054d865e2ef381b31c6739 | ORPH
powerpc64le  |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/874a631248bdfe3d4339a99850f2ecf46e53ba71 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                       unknown | 3 
                 dovecot-2.4.5 | 1 
google-breakpad-f49c2f1a202... | 1 
              host-rust-1.99.1 | 1 
               linux-pam-1.7.2 | 1 
             xapp_xhost-1.0.10 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |         dovecot-2.4.5          | NOK | https://autobuild.buildroot.org/results/80e6c8b16d12c95ba5a8b0bf38f9b174560599e6 |     
    i686     | google-breakpad-f49c2f1a202... | NOK | https://autobuild.buildroot.org/results/b7ec817a019ea5a9c133440d2b482bde4382d87d |     
   x86_64    |        host-rust-1.99.1        | NOK | https://autobuild.buildroot.org/results/830274f9d9173c0ecbcc87fc8fdc78997a1c5d65 |     
powerpc64le  |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/136d1a49fbad0a3b59291007fda046e448464df9 | ORPH
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/fe9beec115cdf3f0c11e62e62103ee791031ff20 |     
  mips64el   |            unknown             | TIM | https://autobuild.buildroot.org/results/750e7984078774e948c7005fa5ddf0f67b042016 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/aba8b98a3fbb5a6616c00da3e1e4a2abc80f7ed6 |     
powerpc64le  |       xapp_xhost-1.0.10        | NOK | https://autobuild.buildroot.org/results/d89d9a4b8940d6922aa755ff45a07f6c6ec76a54 | ORPH


Classification of failures by reason for 2026.08.x
--------------------------------------------------

amazon-ecr-credential-helpe... | 1 
                  ffmpeg-6.1.5 | 1 
              host-rust-1.97.1 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
                 rtl_433-25.02 | 1 
           sane-backends-1.4.0 | 1 
                    sbctl-0.18 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  riscv64    | amazon-ecr-credential-helpe... | NOK | https://autobuild.buildroot.org/results/9c9bbffffd69f1cb6149366d1ec2114bd143120b |     
   x86_64    |          ffmpeg-6.1.5          | NOK | https://autobuild.buildroot.org/results/7cf332058b49c2676e08a4384e7fb29377bf6c3b |     
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/21c6465ed7aa03f2a3c071620945e29f99504799 |     
powerpc64le  | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/1a2df376ef6c88da7c34f678eba832f2d25f5d3d | ORPH
    i686     |         rtl_433-25.02          | NOK | https://autobuild.buildroot.org/results/2bb6c19a1e96bbcd2f67410e68a25763dfb2bc58 |     
powerpc64le  |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/2faff9c49a215f3a7ae76c255208295555043d0e |     
   mips64    |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/710981bc20e8771f94e57bd46fc098015954e146 | ORPH
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/7155aa7ec20e5108d39a643723059a997d602a75 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                       unknown | 3 
                  bcusdk-0.0.5 | 1 
                    ccid-1.5.2 | 1 
        host-python-lxml-5.3.0 | 1 
            host-skopeo-1.18.0 | 1 
                  libdex-0.8.1 | 1 
               libnpupnp-4.2.2 | 1 
               libunwind-1.8.1 | 1 
                  liburing-2.6 | 1 
        ltp-testsuite-20250130 | 1 
                  mender-3.5.3 | 1 
             parsec-tool-0.7.0 | 1 
                    qemu-9.2.0 | 1 
                    wipe-2.3.1 | 1 
  wireguard-tools-1.0.20210914 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |          bcusdk-0.0.5          | NOK | https://autobuild.buildroot.org/results/9a71372643ac93ce74203ceb10934a529753c4e5 |     
   arceb     |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/acc53d4efac92894d044e4b99353cfe711223a0d | ORPH
powerpc64le  |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/dd92162674036a8a0fa56673d1a032c2be19a8af |     
   x86_64    |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/3096adfe49b8ae4906bb96326001d87ae3d4a398 |     
  mips64el   |          libdex-0.8.1          | NOK | https://autobuild.buildroot.org/results/55097c51a60d3dea90132a21353764adcd3e34f0 |     
   mipsel    |        libnpupnp-4.2.2         | NOK | https://autobuild.buildroot.org/results/2b104fa96bf443d0927ddb323c4e2e670d03531f |     
    arm      |        libunwind-1.8.1         | NOK | https://autobuild.buildroot.org/results/33102362f23dd4e4721b146de2e58842d73e931f | ORPH
   x86_64    |          liburing-2.6          | NOK | https://autobuild.buildroot.org/results/11de143e69c547fd399655e4056102f1af4b7322 |     
 microblaze  |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/0e045273c0eb2c7192fd146f6742a7541ac36af3 |     
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/cffbcb7840dc62ab6d7da1a3676f953c09ba774b |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/c3fc24523c105ade871c2f6c88d5fd01bf44ab76 |     
  aarch64    |           qemu-9.2.0           | NOK | https://autobuild.buildroot.org/results/94c0d270c2da67682e76e72ec70b393627a76454 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/a092de0b121cc39f3453e8d611a997a6464d34ec |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/175e945cd8e6d1b24ede3f030ab271f3cf285049 |     
   s390x     |            unknown             | NOK | https://autobuild.buildroot.org/results/d8cc3828ac906be7d37e4b79060f9735e1d8beef |     
  aarch64    |           wipe-2.3.1           | NOK | https://autobuild.buildroot.org/results/bafc047191cc0df2386b9ca0551d26ca26a68570 | ORPH
powerpc64le  |  wireguard-tools-1.0.20210914  | NOK | https://autobuild.buildroot.org/results/e65792648e69255aa88e8674e926ac340556f881 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
