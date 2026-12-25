Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D48606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 04:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ohmD7Tp9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne6NP4DZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 221F440510;
	Fri, 25 Dec 2026 04:27:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vb3dayAsEn-n; Fri, 25 Dec 2026 04:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1BA6C40928
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798172854;
	b=OPZOlDCiNX5s1zAsev8Pq566vOWASDvJTEgszOgFy86rtSxQoXspN1ndlvk9LFE2fTod
	 qqGq4xRPQitSso0d+6omuoLHll+AGXoMFXlOWin5dEsQknEJ8rW7vyTeffP2TTG0t64v8
	 A4kRj6qGRZCgkt3uL3thl0a5nWz/ZunckicLJXyqh0kQ/EyUDXLrEBOoc0NNvBwBvlZh+
	 qRRd4aPc/uGfL50WJDnkFRDo7a6y9WJFRQpkPN3H9Eu/zzWgKW4WvWVX1frkqgABqv76y
	 yaVg+l4qRcndFYzJr5RdUAjjc8zRhYXT//p3wJSEtgQLooC/WyMHVG46fjldWRmbhzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OH4JB/77DkJSlbyMkonF2LkwAs9gSb+Lj06qTJbvHlY=;
	b=TUCiMzYwrZh3KtJV4jinw1hwgavgMw9kYgN827nchW0mtvKGwLY831gLSa/j7XU8bE4f
	 0cIRMcDuCEziwBUQNp/CruGFquWwIo+ojYNyew8b5ZlYfLq97h1lfhlstLS4rNS1Sfcva
	 jIj+YrqFsl4hwsYLyokMeH6c9gqfH/NdKJhfABmcLWmWvtWS0/RjM2tycWMRWa18JRwCs
	 ias26TLmSrATISsWalwOPOFcQF5xE17Pi8369Iu9GtZHYtzQkmAdWlvGf3btQiITDaPlj
	 gGmPGbHhXhK8NX93i83EWubAZdketN5RrfPbl6uEGPPG70IuUhu0ZEtHDaXRbfv9BOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne6NP4DZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798172854;
	bh=OH4JB/77DkJSlbyMkonF2LkwAs9gSb+Lj06qTJbvHlY=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ohmD7Tp9GADwvgh1+wXzQEI1WHIg15uCEhIlGe36LozaJqX/A7Vf/zX9EtyzwshRY
	 /JC6k4wgvI8MyXpDhXQ0rgAG4b98zpLPQwT9ivPJbHZctkUYJLXJ4745SdgpwRpmoN
	 REMuCrBkSjcth9Lre0rYGyy4zvZ7J5Cn/bD1/ac04sw0gFMuILd4EpgKd3BFu3el1b
	 HWAnAayTSJYBW6yy36Dm1CACZY/buvp9y9d6D8qu4ZLWzbNTB4PWd3coyIdE7ysXSo
	 Bu32U5LS83SZlA7bbmf04sd2pWxjHbaj8znbvDFd5ylmyOCoZU08NBMbll2GjQMdSG
	 JV/GZgoB5VzIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1BA6C40928;
	Fri, 25 Dec 2026 04:27:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E9162FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 04:27:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1424F40928
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 04:27:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SOwXuo6bKmlC for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 04:27:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E386C40510
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ne6NP4DZ
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E386C40510
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 04:27:29 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so1449787f8f.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 20:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798172848; x=1798777648; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bNpw9LfRYxQ9NS5/w4T/b0yIguatYClRO3dhbSLGZWo=;
 b=Ne6NP4DZvNBPUf+Sf8pNxFuWu6YrvfCLOulomR8Tj4+Z71B9r1hE++qDmtV2S6oufs
 ilB3JNzF7iBos/t1rOuD7QEMVxUqIPstLegrgQ341u6qP3VFC/WTKgGsJm4bMzbbOxw5
 X1kBp6f5X8Owh1ZsAt+/wE86l6z1h1Q09pKwo7wDVRrhHOH+NzsgDFuR6R4oES8RKC+F
 TuRFy48PH4GyW5KF2xqV4Jk9wyuOGTWm7bkPqwrVugnuT65yLIxI2V6OiDhyLfhsSKMB
 n38esL1Zcb+OUzpSYAuwmc/NicDumb4uX/Sa/wprMdJVpP3bbb/nKFdRaIkI9xY+7WE+
 59TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798172848; x=1798777648;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bNpw9LfRYxQ9NS5/w4T/b0yIguatYClRO3dhbSLGZWo=;
 b=GC21IjVHjpVx2bSB4Ks+Z7yPqnbXdB2G0RJwtL2Mh3BTZocsplgcdYy0jmZ+rq6r5C
 /p1q4buCd26F28/XFm7Ka0xBxJSnFUAwCIJAnnw8Sf2QPRjnzUTx+u7xtLeG6+n5mZ4g
 7SBeHw11cORcxAP8QSoHEzCduUA36TxZOOhg9iqtU3DTu5T6WdbbLKZz9e4Z9d3LvHNt
 1Nd4tTY+Xbt0jzcalSumlDlABGHqr4xTwfWB/vAz9Se6rqdbLeVA1hbUug19bQNl/eWr
 5LuEChb0X67G/B7S8E4nySidlR64EOCqBgeWg/hYEwVMk9COoq3NkCSH7WW0Mr+g4xWI
 ETYA==
X-Gm-Message-State: AB4q+uGn071nNhXcIGH92q+7ajO676AdjjPH1Tuvj8YV6bZXwOqFgHBD
 9CGWyxiYEnoq0QJEq5da4541Sh/4pL2i7vjm6jetGfLbtUsF/0RXnTXisLQLW9zW
X-Gm-Gg: AZFdTZdT14XmUHuYLDeYjF9VuCYVv1Sf7s09C6dM89/r5pVRN+1mV2vCQ4RgCD7A+aT
 uyeIhfAXRUFB+tGjKFG1hIdqL5H7+eZC5JQUoEBn0fdcPp5sD9DqSSyoSH8hNK6mYrLNfynzJCJ
 oPP9hRxUUPT7ui8rnnGAl5Ml/XLvoVxxSBUbu0naiTmfcpyB4VyhVu3cFLKkwZj0avkMGDnJVOS
 o8xw6J1Z1YhsWsj4HkXXYmrll3WFUrJzDu8E56VnnRDkKByVOvIOFKa4WQttMLu90BBjjdZsDey
 CuWtt/n4IOEoUlMVIjKcnY9xLIy5794Kbb5/aQqru9N+AIF5sYhmsAyanT4AXENeI+8q8QDvQn+
 WTXpJcY2tmFEw0Id94mmdteEiVNw34NJoArgP1VT0TBY/zSGYU8EO0efDw49/93SaFVJypiOj+1
 thocAlFH1fVdjLowbbUpc5EI4AqhoNcDDbcYn9MExh17IQQNLBZatrbcyMe31v8/P+tAv04I38O
 2eHoZ4IxcxKV8jPjAFpudctgpwLs0/bS2IPAv4frpuhlnEywuvqRLKPXHdjfsPnum8ZOvNKol90
 hQTsX4165Lbg1Fo8KCqNZGNbrTzmMoPp2yjkUTYyJhzm0yhdlG6jbg==
X-Received: by 2002:a05:6000:2085:b0:4a7:1fca:e52d with SMTP id
 ffacd0b85a97d-4effbcba714mr18145571f8f.9.1798172847420; 
 Thu, 24 Dec 2026 20:27:27 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm33650391f8f.25.2026.12.24.20.27.26
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 20:27:27 -0800 (PST)
Message-ID: <6b2df0af.7d9748d7.194ec1.852c@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Fri, 25 Dec 2026 04:27:26 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-24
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

Autobuild statistics for 2026-12-24
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 10  | 12  |  0  | 22  |
  2026.08.x  |  3  |  8  |  0  | 11  |
  2026.11.x  |  4  |  6  |  0  | 10  |
    master   | 41  | 114 |  0  | 155 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 18
            host-crudini-0.9.6 | 12
        python-automat-25.4.16 | 4 
                 uclibc-1.0.60 | 4 
                        chawan | 3 
             host-libbpf-1.6.2 | 3 
    host-mender-artifact-4.4.2 | 3 
               libglib2-2.90.2 | 3 
                   perl-5.44.0 | 3 
             batman-adv-2025.4 | 2 
                coreutils-9.12 | 2 
        edk2-edk2-stable202608 | 2 
          host-mosquitto-2.1.4 | 2 
             host-rust-1.100.1 | 2 
 ibm-sw-tpm2-rev183-2026-08-26 | 2 
                    lua-ev-1.5 | 2 
             open62541-v1.5.10 | 2 
                 rtptools-1.22 | 2 
                 xenomai-3.2.5 | 2 
             alsa-lib-1.2.16.1 | 1 
am33x-cm3-fb484c5e54f2e31cf... | 1 
                 binutils-2.47 | 1 
                bpftool-v7.5.0 | 1 
         cloudflared-2026.10.4 | 1 
cpuinfo-8a1772a0c5c447df2d1... | 1 
             dahdi-linux-3.4.0 | 1 
                   duma-2.5.21 | 1 
esp-hosted-e607bcc693034984... | 1 
              execline-2.9.6.1 | 1 
                    ffmpeg-9.1 | 1 
                      fio-3.42 | 1 
glibc-2.44-101-g30ff431b19f... | 1 
                host-odb-2.4.0 | 1 
kismet-52bcb902e36b2df1562c... | 1 
            kodi-22.0rc2-Piers | 1 
           libimxvpuapi-0.10.3 | 1 
             libopenssl-3.5.10 | 1 
                linux-6.12.123 | 1 
                 linux-6.6.166 | 1 
                      mksh-59c | 1 
                    musl-1.2.6 | 1 
            nodejs-src-22.23.5 | 1 
                 openmpi-4.1.8 | 1 
package/python-scipy/python... | 1 
             parsec-tool-0.7.0 | 1 
          pkcs11-helper-1.31.0 | 1 
        python-executing-2.3.0 | 1 
        python-mwclient-0.11.0 | 1 
          python-pathpy-12.5.0 | 1 
          python-pycares-5.2.1 | 1 
                  redis-8.10.3 | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
                safeclib-3.9.1 | 1 
       sp-oops-extract-0.0.7-1 | 1 
                 systemd-262.2 | 1 
                 udisks-2.12.1 | 1 
             util-linux-2.41.6 | 1 
           virglrenderer-1.3.0 | 1 
            vorbis-tools-1.4.3 | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/6595f73bc7a02cb64559ad19ea06ebac87e5f1fd |     
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/cea886e0630724af741ace380021be5c6478edbf | ORPH
  mips64el   |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/7745e0496a62f3108e9fd90992959cf515b9f85d |     
  mips64el   |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/1cf6e9c2dfb373e4d59bf0f5da970a41dc817bb5 |     
  aarch64    |         binutils-2.47          | NOK | https://autobuild.buildroot.org/results/a9f93b832754a90fc6d706bcb1d097d5aa2decad |     
   x86_64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/ca4fac209190fcad564e211c88c4c2b3eb2284bb |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/fe5762cb7d9a6619a1b56cc0f056bcddef1a6738 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/8b28796a4a6115cef0b7b928b2b46b0ccf8ec01a |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/282c0bcb1630050385514143a2272bd75b7bbdf6 |     
    i686     |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/17cfe0f0846faada278ad890af30e13c5011d80b |     
  mips64el   |         coreutils-9.12         | NOK | https://autobuild.buildroot.org/results/a3417b3ea041ada8cd220f53fadfbd8f4d5c9f33 | ORPH
    arm      |         coreutils-9.12         | NOK | https://autobuild.buildroot.org/results/7b2f8c9f137f8fa5d5b27e1105d86e284a75b8e3 | ORPH
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/c1180ec7635c76610dcb4e2f20e266b4cebeeefd |     
powerpc64le  |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/3c4963669304734922ee4cf859e6c46f396f3ab5 | ORPH
powerpc64le  |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/feb17fbf2ee1e7dc32a503329a2e4dd95cc04e16 | ORPH
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/c54cd2f02c9d5384d33194c1df39cc253eb36d39 |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/9a0d7c473eccf6b92c0cebdc4367264ba76592af |     
    arm      | esp-hosted-e607bcc693034984... | NOK | https://autobuild.buildroot.org/results/24839ca2b0eb3eee6f0af594ac16f8f54dde3524 |     
  mips64el   |        execline-2.9.6.1        | NOK | https://autobuild.buildroot.org/results/f062873192a3acf97a804231524e1b7d29ba9c75 |     
powerpc64le  |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/03d7c4b7937ae981d368d3ec59c3ff2036d79f58 |     
  mips64el   |            fio-3.42            | NOK | https://autobuild.buildroot.org/results/be55b1a17ef2d68f11c4de8198afb6381014747c |     
    arc      | glibc-2.44-101-g30ff431b19f... | NOK | https://autobuild.buildroot.org/results/1bc773fb3dbd2cfadfb244ed877f188e28dc094c |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/7350aad3163b4db8ba26b0fa8103c3361247133f |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/b55f43eb62e91ca39f41676b6fe7abf9843239ff |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/d4257e88f7ffe2cd10a32c8dc4bc710568d75874 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/9c862ea40a238103bd6ba55406583b71ed6e9baa |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/bfc96e3971a46e83884ff999394a236743f5a21d |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/b2b4826af4c91a38513c2d9dc48ec6424f19a412 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/57bec90f6f361dcef02a5c0473b2c8c6a0d8c67a |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/a0fc04a172525dbe4b64b86fd8fe36192840b752 |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/a394727b3deeb074563e98436175c378f047db14 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/dfc6c98a1073bd512cf726128b80f5f12e9f66ab |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/74ce7bf489c4765ec975670fcbf3c2586c98a7de |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/74b512bd15879bf842a3043b77bcaca10db473fe |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/125a977bc4fadca200eb16890ebea2ef854a0d26 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/9f4073c2c6b66b8c9df1d53ea7c880e47813822d |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/1774a1d1305156ba3743ff3699d318ddc3ad947f |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/b5095e811de77b733f489ad4623be345b5636a5b |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/5af4d6efd3a88bf88dfe0e257828428a5540b75e |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/bb2e1047096ada412faad6688556837e822a0936 |     
 powerpc64   |      host-mosquitto-2.1.4      | NOK | https://autobuild.buildroot.org/results/c2b235372cfae1497bc8e86d7e42a8209644bcfa |     
  mips64el   |      host-mosquitto-2.1.4      | NOK | https://autobuild.buildroot.org/results/c2b43ac17be38c22f5d1911b89d736a4948d848c |     
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/78881e9956f4d0a06d83904bedc78bb1a140c555 | ORPH
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/c7b016fec2050b6e6d0e39342188ed2a742cd184 |     
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/06b29801643b5c8a8659779bae9de5ac7587ae0e |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/a12579ca93bace62ceb15eea805ea3978805d8d8 |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/c69da4a1ae8e9b56e355f7f49501d4bd7c862029 |     
powerpc64le  | kismet-52bcb902e36b2df1562c... | NOK | https://autobuild.buildroot.org/results/a0d82a4f99e2b61759ebbb0c7fdb058779132d13 | ORPH
  aarch64    |       kodi-22.0rc2-Piers       | NOK | https://autobuild.buildroot.org/results/88e6a554837fc54623ca1eec531c518233d6b233 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/e5c984a821b0ea65f37fac4412efe33e524102c8 |     
   s390x     |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/16c12a1e43afa036649c5fc81db368337eebf18d |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/e16e269dc9a567cdf3adf292545cfad114fe2e14 |     
    arm      |      libimxvpuapi-0.10.3       | NOK | https://autobuild.buildroot.org/results/c48262ff4945e4031878a51e1bcf3d6ee4647e57 |     
powerpc64le  |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/25bc5715c04296083b03e8bffc8e0566a59fe545 |     
powerpc64le  |         linux-6.12.123         | NOK | https://autobuild.buildroot.org/results/77ddf7441ec8ee44c6ba19e906e63113cad90269 | ORPH
   x86_64    |         linux-6.6.166          | NOK | https://autobuild.buildroot.org/results/18837ab37cc461bd0de5904d130ea08f4777f716 | ORPH
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/b87391ac64f3454005c3288f1dffe7a07903d6cd |     
    arm      |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/3478d2307b70cf55a9f63feb3cee441b2bb613d3 |     
    arm      |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/b2194db7e156c707278f471a427b62e8bafb94a0 |     
  aarch64    |           musl-1.2.6           | NOK | https://autobuild.buildroot.org/results/e5a6fe52594991e7519516a1689870290180aa38 |     
  aarch64    |       nodejs-src-22.23.5       | NOK | https://autobuild.buildroot.org/results/8d2b2d6b70eda1f89698cb93fc2339c31ce74ba3 |     
    i686     |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/e0576727dae2c5412a8f927f482d66793e1b42f8 | ORPH
    arm      |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/bc374ca37eeb0a670d75f7e6a4da46a65f00c2ed | ORPH
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/fd8d92ac108ee25999a345bac987e9aebf44e68a |     
  aarch64    | package/python-scipy/python... | NOK | https://autobuild.buildroot.org/results/5e8db2146ce9c9a728d5b1ca92ebab98ace49675 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/bb6dacbe4ed33cc5f95501343536c29706c07e4f |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/509cfb885b937bd165d2d1492347495d65f919ee |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/0fdfcd8ca0a4727787c789b80500ffe86e4012f1 |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/a34e85cf775e3a83d4fec60eed3337a57d42f9d7 |     
powerpc64le  |      pkcs11-helper-1.31.0      | NOK | https://autobuild.buildroot.org/results/b68e287e65b8b23039f7e2714b3e7e743b5acfbf | ORPH
  aarch64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/7ee85f158b1af912aa9a1412f4275bd766cd4962 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/aec055066851067b937125b2c08dacc95568a01c |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/de6d308a26bfe159a1ac1b846e06c63025c0d3b1 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/54cdd35501199dc1bfaf0ec69c241de286b23e57 |     
   x86_64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/1ddcd536396a74ed6665c06dec1107040c913def |     
   x86_64    |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/1b36bf064e4d04245e09453b816e36b44d0f8468 |     
powerpc64le  |      python-pathpy-12.5.0      | NOK | https://autobuild.buildroot.org/results/09eef84a7422c5dc2cea6ae735488a9503ee95bd |     
powerpc64le  |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/105f82d2d3484090c2059b2ca98a2e26a34ebaee |     
  mips64el   |          redis-8.10.3          | NOK | https://autobuild.buildroot.org/results/b7322e8f5841d5b38aa526cdfda5ec26848fcd22 |     
  aarch64    | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/842758071ee4297e855566c1eb9330766bd0d0fa |     
  mips64el   |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/24c537b65a26bde12c8933fac796f5c175ae781a | ORPH
    arm      |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/65c59d5c32871ade2c0a7f5065d13f75a3a142ab | ORPH
  aarch64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/472552a4f128c48085750039e7c138961fb58f80 |     
  mips64el   |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/9ee21e01d8129a59e17c2c8bb9475561576ee1cd |     
  aarch64    |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/a62473455b6fa47e921f384557be3c82cdebcc65 |     
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/f6cb8ae0aeec6022d35ddeeff79b4d182858bb91 |     
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/555448f26d54302d2d072bea0c7852414ddad1bc |     
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/b537052c9ece269222aadd9d2dea5ef686d888b9 |     
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/d80409033ac3c6ef1d6174b0f63180fea4636dd0 |     
  mips64el   |         udisks-2.12.1          | NOK | https://autobuild.buildroot.org/results/ce3524868e6a225b7b52e33bdc368773036d8d5e |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/e8f4eb731e3b7ed6979fc32671c5e616b36a25cb |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/3d9cd4a07b73c8168f3b30cf0a4cc36aad4f154c |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/57d021704548c87874b98a0d61936af01b358e5b |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/6320e58ddf82391312bc8f108317bf3d4a8d129b |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/decb5652b36c29a0a05d7b3ac8221f7b42c94d47 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/1bdc929458bc95e8473d27148b748bbf0a6f8e4a |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/786e125ea0c0845fbf05b6a59b18836232d79447 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/5753bfe204bad481d989a8ab8d1cc3b13fdae391 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/496d66751517bb54510e4e22d5bf5a16dc215885 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/e622e6afbe093c0def792ced5d41fa15c135083f |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/e9d0139b3ebfcf70757c5253a80bfce6629944ac |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/ec173aa04957ce4034b7363590aa4342943d2e2c |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/be6b91ca3c1f1c26b2f92fa18812bc4724317cf2 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/0e131265b34547bf347b082d9b9edd8c646b0de7 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/86e326ce86d024aa773d35aae5fda7eb753700c1 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/83d6a8b0ae634b2fed6d13a84e5b5bfbb8186000 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/95ac630f6889446fdcedb8e064fda02dfa7e73d3 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c26f956b083cd6f3a3f36e9a8b74034c8ba6dfda |     
  aarch64    |       util-linux-2.41.6        | NOK | https://autobuild.buildroot.org/results/881061f4440d19f52b3981aad9f196dbb6205524 |     
powerpc64le  |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/47f35f81211d6c2e26afc9992d32d6fa0da895fd |     
powerpc64le  |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/1d42a5362ac0f28edbe8aa755777b747c41aa4cd | ORPH
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/45c284b9a4c05a69df67f185be0a9b838ce4f5ae |     
    arm      |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/8de588ceef0ab764a9b6d9380ab4b96e6d6b5237 |     
  powerpc    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/526d854add4c0a9af728fc05f186f458cdc8a150 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

             glibmm2_66-2.66.8 | 2 
                  boinc-8.2.11 | 1 
                 glibmm-2.76.0 | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
rtl8821cu-7f63a9da2e8ed8340... | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |          boinc-8.2.11          | NOK | https://autobuild.buildroot.org/results/5f7dfcea4b87c0f9080b174d29842da162b81eb2 |     
powerpc64le  |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/93c3b3f9117d95cc9fc9594281e69e062fb4cec1 |     
powerpc64le  |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/9377f8be4e1bba614fd5bed190eb57aee55799de |     
    i686     |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/6be8008d734a3f7b0f3bbdd2edfd28f5401b3931 |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/7585eea645b6b6982c408799e20a9f579957aedb |     
powerpc64le  | rtl8821cu-7f63a9da2e8ed8340... | NOK | https://autobuild.buildroot.org/results/fe57c0c3dacc76591e294faf083e0008a29215df |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                 apitrace-13.0 | 1 
cpuinfo-8a1772a0c5c447df2d1... | 1 
                   duma-2.5.21 | 1 
                openntpd-6.8p1 | 1 
                    php-8.5.13 | 1 
python-remi-2022.7.27-37-g1... | 1 
                    sbctl-0.18 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
microblazeel |         apitrace-13.0          | NOK | https://autobuild.buildroot.org/results/0030173259ae1145ed13e8378c8aa80285aeb403 |     
  aarch64    | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/802321b298098b1f94b2d9c5f0268c5970ba05e9 |     
powerpc64le  |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/179e2c130196aad5bbbff760e892edbf5cbbdbd1 | ORPH
    arm      |         openntpd-6.8p1         | NOK | https://autobuild.buildroot.org/results/d2ea73385f605ebf2107d79d0b23170636ecc8b8 | ORPH
    arm      |           php-8.5.13           | NOK | https://autobuild.buildroot.org/results/eb23f99e837fe16e431d09c93bafbee38164e556 |     
   x86_64    | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/2f082e26efdae4147a06adec3e36bf93788895f2 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/725819f0ac6679fc5452e4637f54e0136f2a6a87 | ORPH
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/1f583e2184ecdf98611018dd32ede17b0f45a324 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                cryptopp-8.9.0 | 2 
              dropbear-2026.95 | 2 
        host-python-lxml-5.3.0 | 2 
                   dante-1.4.4 | 1 
host-netsurf-buildsystem-75... | 1 
              host-rust-1.82.0 | 1 
            host-skopeo-1.18.0 | 1 
              libmodbus-3.1.11 | 1 
               pax-utils-1.3.7 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |         cryptopp-8.9.0         | NOK | https://autobuild.buildroot.org/results/226f468c565a9135f1b30f41e337fd2ce06efa6c |     
    i686     |         cryptopp-8.9.0         | NOK | https://autobuild.buildroot.org/results/5ed766e69d507d8e39bc1a40bffc9298e46d664a |     
   arceb     |          dante-1.4.4           | NOK | https://autobuild.buildroot.org/results/43ac9a04cf41925caf4d68b15f97f0b7a7a83066 | ORPH
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/76a85b1024b902a933f80f20f84b4a5c4029beb9 |     
   x86_64    |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/479145a82e7858eb7f208dda50e8911a9f48ef19 |     
   sparc     | host-netsurf-buildsystem-75... | NOK | https://autobuild.buildroot.org/results/3eb8bb31f7a8172a8ca9aeb830cfbf7415e94162 | ORPH
   arceb     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/10d62fc6492439b82ab55a8051894bcb3925d4a9 |     
    arm      |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/3bdbb08f723cacb3664af7efb4f0842fe5d93d8b |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/721ee8350dc46c3813b7de21244e4b6fdb9539a3 |     
powerpc64le  |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/e2330f5dde961e86ad9e89d6b8ff347092484970 |     
  aarch64    |        libmodbus-3.1.11        | NOK | https://autobuild.buildroot.org/results/c9a16e7adddfd11c179ad63a4c3a0a5433923b86 |     
    i686     |        pax-utils-1.3.7         | NOK | https://autobuild.buildroot.org/results/785ae74586e8c7bc1d326bf233a054663e6a8c8b | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
