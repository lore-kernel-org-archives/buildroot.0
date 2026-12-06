Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948FB606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 04:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ENSqtAgH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwP0iCNw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A2DC80982;
	Sun,  6 Dec 2026 04:23:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1mvaIS5e9Kt1; Sun,  6 Dec 2026 04:23:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32975809BE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796531015;
	b=Bp8xwqFCq9gqx/inWMFsbZvRPUBcMpHCTrYNUOo1k9SudJClvqLGzP9cywVmJRqR6TXq
	 drl1zZZIZ/5B9pgyaqXcuPioKW8sAFxBO1YGSMH5cJ7Ypvu9YMOtY3yszriC/LQbIoSkb
	 PoAMePBOdKBnsOsQLglJdbkH0fCM4qrJTtsmK9o6MecIj6ztR9xxvooSSGHwl16LeEUDU
	 t3cDgu2xEkyayKBEf7wH92a3j1UeaLPPJjtkAxbvuq8sA6d9jJfTFZCkeAkd1q2hdOKMk
	 IA2jx1JLHDmd5kwu2BPvfzBpr3XLWGIOKMVZ+CVcMRQm1M50t0GiojMNd6yqqakuI1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796531015;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IsLVA3BuAP5xlQmzWXQIsGlvyNGIJ1j3MnMUob94w0w=;
	b=Fq9sC8i7xO9P4Txx3hMQOVYaZtEnX5z1xEtjgfy9ASErOOAr4aWzhLB3+Zp2f29bjFO+
	 A3Nw0USRg6Idq3RAijUMuwbwftfQIi3fCtjGbwucqXD1Ln59fzGBUqpYF+Px9u76QAQG0
	 p/Dorj4klNLqCma6Vk95UYxDclrH7i1AuScnu43VLKlNcfV5SkHG9jdiZfTqn17nqcH9V
	 JIPVtWqjzO6/1lpDw4KLhzIC0PVZlL7PvC3kA7NCN7DMe6jeHVTinbvFNKuCYyk7UdMhb
	 Gd0aEnUPaYHtbxoKTk1Yc46DDUTaPfYB2LCCiQjT3yNBl3ggUS+7yXni61X29aj36Lg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwP0iCNw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796531015;
	bh=IsLVA3BuAP5xlQmzWXQIsGlvyNGIJ1j3MnMUob94w0w=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ENSqtAgHn9RqTJy9vI5QwcmZG0btmKVGl38XNtLRYtFN/JgNNJuMSrrPqlHfgKm7c
	 ZUhQkUxPrVycdo0obB5hbB21nDZmI4pu/1Z+JaxZv+DVQREUkgktvrDMISZH4PvXz1
	 Cpnx1EmMfRXlmmNwHs4bqelqg+UzopXSZqg2RFNuPsYwvv1mevEs9R2oSMWbpuIhEo
	 Xw/Q+DqPQlhPXuYVXwURA9VH1dxo6hAVJWUHH/wE/ibePH6KJKOvrqQlCppq1oAC0i
	 lBuLQ1JqXju7orHSfvzaVHcn5MMAKTmF692XsajZHUUXdAF1dI1T+Gt4AmucyScmfm
	 5gueQDodJlD3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32975809BE;
	Sun,  6 Dec 2026 04:23:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E4DD478
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 04:23:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3409980970
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 04:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wv_ntfkiIcBj for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 04:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98C3C808C9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gwP0iCNw
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 98C3C808C9
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 04:23:31 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so18885095e9.2
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 20:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796531009; x=1797135809; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3KbpLtFAqvJRYhqRJEm7XP0FpQnxtrud4KgfrOuMVI8=;
 b=gwP0iCNwlxNAA6DnOmFcIWB+QWvedWW4sRCHfHp7ysly/EXaO4lr4dCaymMX95IfVM
 m+LCczIoaKKB/4jZ13R8VDhtuAXkXRGuanV+YlqikA6tsqR4yOqgmjHU1IYpIYi1JpXF
 YGBOucUTaJVv/5mVA+R32wV9TjeuNvKdsEH41eCiewr6zPvxHWdh7lhBFTZAvA5ntdou
 uE2MwNO3wDZkhb5q6158eIA6yLnN6csiK9o+JDH/m1p+MTeXx2FYCZQVUrP5Erb5tmfb
 sDhl7B+001KJ/umd1x3eJBkKv2M1cS0DxyX398ICt5zNEYEh2YRwDujpDH4g1nmwey00
 WUZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796531009; x=1797135809;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3KbpLtFAqvJRYhqRJEm7XP0FpQnxtrud4KgfrOuMVI8=;
 b=kiwjRfC1a/zTEVUXw0XMlWxuSOeZWb7wOU7YTiuJeqO0dVYs3IztmZA8rKKaKy9pAb
 eR/7G8PnnDL+7kHybzdALDI0CPAidSJQFFDnFWf1lkc26QFwmf8X3UfikPPHAfTdWzxo
 GVhzdpHycFUESCezzQM1yAvb76+v2zjslJA4XtDpo1PY5O0nSwX0EmE4PyJi/hqG5dyW
 nodsHdu39OKuY3JFzlZbIv6e/+VGtvls9Nz9WmxJrF7g7Sqjrf1kkYKScZXyYtBXr+xP
 pYWj+1+MN/uXhr701WjcxlVgLI0s2UReqJ19opbVWNvE7CugqF5Uq4nhgJHc/YvlLzCx
 bQsA==
X-Gm-Message-State: APuU4Z8AHtL4j8OPv9jmGw53rkv3hFoPcPZpIyuzKq0GrSjzLXVJGvpA
 FJBuR8NBHTNXMW3mSilFzZJn0gukUn2r/qODURkNEVFOB/RA2VB7UfqLmZ6TDzIO
X-Gm-Gg: AZFdTZe1W8ztOtcMqQ4CNf456JLUkUlO5UujLcWFeKeUgJH4RkZ4r0hZMPgA1PRhuo5
 ZAhltZfuM+LxuJuS/vARkl4JyKdVuiovIbaix8Cn2zKVlKujSIJ4xuVq3PCDPp7eDab0+ZQC/9E
 54wjbd4bUsOSiEe1mJBFrjkWleriA2hOn05uQe/p3FtlMvkmQDpOzc3NV6DDF3c6E4qoWQECTDF
 ZFu0QQiwA1V1qRDU06qh5xAl6mHKriMf/oHW1F/QEY5jNKAkAi1J4PJERLl09tz957AUhzJeQXT
 A4q/Vy7JAhZdT3sH02i3cpqendVVWYgXnK5AoiBabqV07N1moWHEO6svsnbdyLXXQcZBamF68kd
 L/J3KhWnKOKSVQBwVN14PsxewN0CdRRqbfxchk5l77DIj7ckG9hMIc76NLIWsvASOmWgc5XHCdj
 iAFBZO5XYg8I8T7jjNyUrVRxiix8k4fYU6+HleBnlyehyyUy9Pv5MEgConp0TN0OReUQp0mE+HA
 S/wyK3hyHAZZupRwhoiC2fRJcxNNjdmNZ/4SFevSgcYfZn9LMNI9Nt9DIQZZZvGMXvR9//oEtzT
 /GoQu5d4CRNp3S3AXG/GcMhwaTjZy+B6
X-Received: by 2002:a05:600c:3144:b0:4bb:5c92:ce22 with SMTP id
 5b1f17b1804b1-4bbeb84ccdbmr133343845e9.8.1796531008968; 
 Sat, 05 Dec 2026 20:23:28 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm297113465e9.13.2026.12.05.20.23.28
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 20:23:28 -0800 (PST)
Message-ID: <6b14e340.9ab8ba52.59a0a.c85d@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sun, 06 Dec 2026 04:23:28 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-05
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

Autobuild statistics for 2026-12-05
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  7  |  8  |  0  | 15  |
  2026.08.x  |  2  |  4  |  0  |  6  |
    master   | 27  | 57  |  0  | 84  |

Classification of failures by reason for master
-----------------------------------------------

             host-libbpf-1.6.2 | 5 
                       unknown | 3 
                 glibmm-2.76.0 | 2 
             glibmm2_66-2.66.8 | 2 
    host-mender-artifact-4.4.2 | 2 
                 lcdproc-0.5.9 | 2 
                    lua-ev-1.5 | 2 
           uboot-tools-2026.07 | 2 
                 xenomai-3.2.5 | 2 
                     acl-2.4.0 | 1 
                  boinc-8.2.11 | 1 
             can-utils-2025.01 | 1 
                cryptopp-8.9.0 | 1 
        edk2-edk2-stable202608 | 1 
                    ffmpeg-9.1 | 1 
                      fio-3.42 | 1 
                 haproxy-3.4.8 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
             host-rust-1.100.1 | 1 
          host-xfsprogs-6.19.0 | 1 
                libupnpp-1.0.3 | 1 
           libwebsockets-5.1.0 | 1 
           libzenoh-pico-1.2.1 | 1 
                linux-5.15.227 | 1 
                 linux-6.1.193 | 1 
                 linux-6.18.66 | 1 
               linux-pam-1.7.2 | 1 
                  linuxptp-4.4 | 1 
                 mdevd-0.1.6.5 | 1 
               owl-linux-1.0.7 | 1 
             parsec-tool-0.7.0 | 1 
               pulseaudio-17.0 | 1 
         python-logbook-1.10.1 | 1 
python-remi-2022.7.27-37-g1... | 1 
                rdma-core-62.0 | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
           sane-backends-1.4.0 | 1 
              syslog-ng-4.12.0 | 1 
               tcf-agent-1.8.0 | 1 
                 uclibc-1.0.60 | 1 
          usb_modeswitch-2.6.2 | 1 
           virglrenderer-1.3.0 | 1 
                  xxhash-0.8.4 | 1 
                     yq-4.49.2 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
microblazeel |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/4a783a3f96f6ac93a982e6672254b88a13a755e6 |     
    i686     |          boinc-8.2.11          | NOK | https://autobuild.buildroot.org/results/14313be3f5e8e737f913def332d6f34047543db0 |     
    m68k     |       can-utils-2025.01        | NOK | https://autobuild.buildroot.org/results/231325e125e00b17aa703209bdd7837f7b6b4c0b |     
powerpc64le  |         cryptopp-8.9.0         | NOK | https://autobuild.buildroot.org/results/9e4eaba8cf00b820f699e052371467801b7427e1 |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/d7906ffcf87be6270047e4eb2e4f95317e39ff4a |     
powerpc64le  |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/4d7c03463932dff9389d66d78e726986b95654be |     
    i686     |            fio-3.42            | NOK | https://autobuild.buildroot.org/results/c169f541d939fe886e5e51b9e7d77f113094a189 |     
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/39ce484462069079007cd2b6ce3142b30fdca3f4 |     
microblazeel |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/61ec7258a377f07814228123347cd673fbec4b0e |     
  aarch64    |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/dc2b07565f345152fe800ea7084277e2fc18b20f |     
    arm      |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/75874e26b04091b865f1fca0cfb28b84a0847fb8 |     
  riscv64    |         haproxy-3.4.8          | NOK | https://autobuild.buildroot.org/results/aea5b84391969aca9639668c647368d678efdc4a |     
   x86_64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/ccade2b44f28f66621a999d19e7b546cf7a4c963 |     
    hppa     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/d9490f13c91cc419fb2c369f7a17d1b6e0e675ae |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/56baf2d235d05d178bc9b03f22a2ba03f322d126 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/7de57763b9ce5ccb90c5a7919fc00a5063f23440 |     
 aarch64_be  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/149b2763fd11bb4181bc3982539ef73923367961 |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/e27cc09e8cf2f749bbc575bdb1eb5ae0ee392c85 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/6a1b413cd9d2eb46a8067f0b0a80b194f8fdd3dc |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/3a4ea14b0898b7a0a28ebba90e2808de6bde9cb5 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/a72a07c44a29ab410abf1b40101da158a0f04e23 |     
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/43f4b40fbac36fa7f0a329445f15a3caf9dab2d0 | ORPH
  mips64el   |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/d078ca3d23d59c03ff4c55afc9b386dbc7264e6f | ORPH
    mips     |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/28e05558edc1e08ed5cb50d67cb57ca06b7d15a8 | ORPH
    arm      |         libupnpp-1.0.3         | NOK | https://autobuild.buildroot.org/results/f3bc19fe1c34062daf466d828f9d2f660fa7ebb3 | ORPH
   x86_64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/6dd159e9e9136c60cacfd242eb320cf37c596dee |     
  riscv64    |      libzenoh-pico-1.2.1       | NOK | https://autobuild.buildroot.org/results/8aa8ed3ffc547ced61f662709c4bdf2c14a6b0e7 |     
    i686     |         linux-5.15.227         | NOK | https://autobuild.buildroot.org/results/1b77632faa5c740e9e59825c2a111345e8cb7f47 | ORPH
powerpc64le  |         linux-6.1.193          | NOK | https://autobuild.buildroot.org/results/8c423fff2ceaf29f3b9cece1838ddd83e0a322fc | ORPH
powerpc64le  |         linux-6.18.66          | NOK | https://autobuild.buildroot.org/results/44847d5380cc5dfd4d3a3bf3b23268769d2d32ee | ORPH
 microblaze  |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/11a2c52532fac73069e89b5b2d4c8fb07c530c2a | ORPH
  riscv64    |          linuxptp-4.4          | NOK | https://autobuild.buildroot.org/results/a2c257c015057b0c6877f8026d74647aeb2cc14a |     
    i686     |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/cf3fdbac55064c938df86d8248b530cd83a3c8df |     
    arm      |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/c3e87cf1ac488d7dacf26a71da0c27195c97304c |     
powerpc64le  |         mdevd-0.1.6.5          | NOK | https://autobuild.buildroot.org/results/c0b1ba9612c1b6250262a98844f0db49ac9908ba |     
    arm      |        owl-linux-1.0.7         | NOK | https://autobuild.buildroot.org/results/92ac534761c1dcd9dac559924e8c87a64de4a36c |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/c92880b6b95614320ee942d6f609e32cbcc50257 |     
  mips64el   |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/48787cdd608fdd84bd279f99e42b7834c609b314 | ORPH
    arm      |     python-logbook-1.10.1      | NOK | https://autobuild.buildroot.org/results/f4a0620e5863ff57e47786a1a7f259b91fb16e75 |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/f53b470ba72c8a3b9cc2a19f9167a390788681c4 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/87fac1aaaf67f34054dd58d8a1557e3058767a99 |     
  mips64el   | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/383d20f52e260255144e018350a5db6f773c525d |     
  mips64el   |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/2a8695cddbfb27b9f8b3f5d158d19e453c6295a4 |     
   mipsel    |        syslog-ng-4.12.0        | NOK | https://autobuild.buildroot.org/results/4b7e5695a0a186896b9e431e636f9970bf3b1f77 |     
    arm      |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/59a22550224342bc6b6d9100e64b4f66696bad82 |     
    i686     |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/8a1fe539d90f6e204725d1522df50dbc6d7a69be | ORPH
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/1224e588ea7eadbcbc1ce3cda7fabf750af54a61 | ORPH
   x86_64    |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/a5675696eba19e2b870cede2dffb6bf97c3b84a7 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/116712b895b3d98aa92a0432a47929441490c1eb |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/7eb4a7e63130b09dc8b42dfd88faf8ddebabe0c1 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/f0e804372589e6a12c7c21dfe469d78170fa54e0 |     
  mips64el   |      usb_modeswitch-2.6.2      | NOK | https://autobuild.buildroot.org/results/079f8a7e2affb3d9d160ee30569d645258b75184 | ORPH
  mips64el   |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/94ce05a8451f3abe3d86f3c54bf0c5368ecdca25 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/61a03d94ef90b8aa34fe8960725c9372e6903fb3 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/45cd5cd2eb09165c6201242359ab020f1ac27338 |     
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/bae3cf65dab5942cbb43b7c2f95d987f23409e99 | ORPH
   x86_64    |           yq-4.49.2            | NOK | https://autobuild.buildroot.org/results/75b7343c64f20b7bcbcd4b5f2fc483b6577798ec |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                   duma-2.5.21 | 1 
        edk2-edk2-stable202602 | 1 
                    mosh-1.4.0 | 1 
python-remi-2022.7.27-37-g1... | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/73ff71d7cb8cf334e2d36b9ce3c7b7c73fddd401 | ORPH
    i686     |     edk2-edk2-stable202602     | NOK | https://autobuild.buildroot.org/results/53f49c382adb7bf669943ebcf8224bab9741ce2b |     
    arm      |           mosh-1.4.0           | NOK | https://autobuild.buildroot.org/results/4acb3838328d7a2655742ac6f5c4addcc6fc221d |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/6cb14397c43cf7f53aa3528bff9fb1d4af9fb72d |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

rtmpdump-6f6bb1353fc84f4cc3... | 3 
                    ccid-1.5.2 | 1 
              libmodbus-3.1.11 | 1 
                 libv4l-1.28.1 | 1 
           oath-toolkit-2.6.12 | 1 
                       unknown | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/718deef207f7446095d2f93d5b65429d958fb988 | ORPH
    arm      |        libmodbus-3.1.11        | NOK | https://autobuild.buildroot.org/results/d4e675c2f154dfa5ad1d29a0f7f6cda06c0a2bf7 |     
   arceb     |         libv4l-1.28.1          | NOK | https://autobuild.buildroot.org/results/df51bd8ef28e340078cd1d83a86049cfde7157f1 |     
  aarch64    |      oath-toolkit-2.6.12       | NOK | https://autobuild.buildroot.org/results/022ff200a85bf5a2810f0dafdfaaf1c605531592 |     
    arm      | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/06dcbd389ae5f4ef71759d2c60390bee17b22422 |     
  mips64el   | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/eacd1082e978336994cf17e6ce502ddc4e10a144 |     
  mips64el   | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/672b38d0c7c4e9f95444c158db375e70131271ec |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/22214b6b5edbe994acc0d9e8fb4dda88afb7a5fc |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
